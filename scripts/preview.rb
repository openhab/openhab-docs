# frozen_string_literal: true

# Builds a preview of the local working tree of this repository using the openhab-website stack (VitePress).
#
# Usage: ruby scripts/preview.rb [dev|build] [options]
#
#   dev    (default) Start the VitePress dev server and sync changes to the docs while you edit
#   build  Build the static website into <website>/.vitepress/dist and serve it
#
# Environment variables:
#   OH_WEBSITE_DIR   Use an existing openhab-website checkout instead of the managed clone in .website
#   OH_WEBSITE_REPO  Repository to clone the website from (default: https://github.com/openhab/openhab-website)
#   OH_WEBSITE_REF   Branch or tag of the website to use (default: main)

require "digest"
require "fileutils"
require "open3"
require "optparse"
require "pathname"

DOCS_ROOT = Pathname(__dir__).parent.expand_path
MANAGED_WEBSITE_DIR = DOCS_ROOT / ".website"
WEBSITE_REPO = ENV.fetch("OH_WEBSITE_REPO", "https://github.com/openhab/openhab-website")
WEBSITE_REF = ENV.fetch("OH_WEBSITE_REF", "main")
MIN_NODE_MAJOR = 24

# Files that trigger a re-sync of the docs when changed in dev mode
WATCHED = %w[src/**/* images/**/* .vitepress/docs-sidebar.js].freeze
SIDEBAR = ".vitepress/docs-sidebar.js"
POLL_INTERVAL = 1

options = { command: "dev", update: true, serve: true }
OptionParser.new do |opts|
  opts.banner = "Usage: ruby scripts/preview.rb [dev|build] [options]"
  opts.on("--no-update", "Don't update the managed website clone (.website)") { options[:update] = false }
  opts.on("--no-serve", "build: only build, don't serve the result") { options[:serve] = false }
end.parse!
options[:command] = ARGV.shift if ARGV.any?
abort "Unknown command '#{options[:command]}', use 'dev' or 'build'." unless %w[dev build].include?(options[:command])

def run!(*cmd, chdir: DOCS_ROOT)
  system(*cmd, chdir: chdir.to_s) || abort("❌ Command failed: #{cmd.join(" ")}")
end

# Runs a command and only prints its output if it fails
def run_quietly!(*cmd, chdir: DOCS_ROOT)
  output, status = Open3.capture2e(*cmd, chdir: chdir.to_s)
  return if status.success?

  puts output
  abort("❌ Command failed: #{cmd.join(" ")}")
end

def check_node_version
  version = `node --version`.strip.delete_prefix("v")
  major = version.split(".").first.to_i
  return if major >= MIN_NODE_MAJOR

  abort "❌ The website requires Node.js >= #{MIN_NODE_MAJOR}, but found #{version}. Please switch your Node.js version (e.g. `nvm install #{MIN_NODE_MAJOR} && nvm use #{MIN_NODE_MAJOR}`)."
rescue Errno::ENOENT
  abort "❌ Node.js not found. Please install Node.js >= #{MIN_NODE_MAJOR}."
end

# Returns the website directory, cloning or updating the managed clone if required
def prepare_website_checkout(update:)
  if ENV["OH_WEBSITE_DIR"]
    dir = Pathname(ENV["OH_WEBSITE_DIR"]).expand_path
    abort "❌ OH_WEBSITE_DIR #{dir} is not an openhab-website checkout." unless (dir / "scripts/prepare-website.rb").exist?
    puts "➡️ Using website checkout #{dir}"
    return dir
  end

  dir = MANAGED_WEBSITE_DIR
  if !(dir / ".git").exist?
    puts "➡️ Cloning website #{WEBSITE_REPO} (#{WEBSITE_REF}) into #{dir.relative_path_from(DOCS_ROOT)} 📦 ..."
    dir.rmtree if dir.exist?
    run!("git", "clone", "--quiet", "--depth", "1", "--branch", WEBSITE_REF, WEBSITE_REPO, dir.to_s)
  elsif update
    # .website is managed by this script, local changes in it are discarded
    puts "➡️ Updating website clone to #{WEBSITE_REPO} (#{WEBSITE_REF}) ..."
    run!("git", "fetch", "--quiet", "--depth", "1", WEBSITE_REPO, WEBSITE_REF, chdir: dir)
    run!("git", "reset", "--quiet", "--hard", "FETCH_HEAD", chdir: dir)
  else
    puts "➡️ Using website clone without updating it"
  end
  dir
end

# Runs `npm ci` if node_modules are missing or package-lock.json changed since the last install.
# The dependencies of an external checkout (OH_WEBSITE_DIR) are managed by its owner and only installed if missing.
def install_dependencies(website_dir)
  return if ENV["OH_WEBSITE_DIR"] && (website_dir / "node_modules").directory?

  lock_hash = Digest::SHA256.file(website_dir / "package-lock.json").hexdigest
  stamp = website_dir / "node_modules/.docs-preview-lock-hash"
  return if stamp.exist? && stamp.read.strip == lock_hash

  puts "➡️ Installing website dependencies ..."
  run!("npm", "ci", "--no-audit", "--no-fund", chdir: website_dir)
  stamp.write(lock_hash)
end

# Mirrors the files of src into dst, writing only files whose content changed.
# Writing unchanged files would make the dev server reload every page.
def sync_tree(src, dst)
  return 0 unless src.directory?

  changes = 0
  src_files = Pathname.glob(src / "**/*", File::FNM_DOTMATCH).select(&:file?)
  src_files.each do |file|
    target = dst / file.relative_path_from(src)
    next if target.file? && FileUtils.compare_file(file, target)

    target.dirname.mkpath
    FileUtils.cp(file, target)
    changes += 1
  end

  expected = src_files.to_set { |file| file.relative_path_from(src) }
  Pathname.glob(dst / "**/*", File::FNM_DOTMATCH).select(&:file?).each do |file|
    next if expected.include?(file.relative_path_from(dst))

    file.delete
    changes += 1
  end
  changes
end

# Re-processes the docs and syncs the result to the website, mirroring the copy steps of prepare-website.rb
def sync_docs(website_dir)
  run_quietly!("ruby", "scripts/prepare-docs.rb")
  changes = sync_tree(DOCS_ROOT / "docs", website_dir / "docs")
  changes += sync_tree(DOCS_ROOT / "images/addons", website_dir / "public/logos")
  changes + sync_tree(DOCS_ROOT / "docs/configuration/iconsets/classic/icons", website_dir / "public/iconsets/classic")
end

# Copies the docs sidebar like prepare-website.rb does, returns the number of changed files.
# The sidebar is read with fs by the VitePress config and thus not watched by VitePress: touch the config to restart the server.
def sync_sidebar(website_dir)
  src = DOCS_ROOT / SIDEBAR
  dst = website_dir / ".vitepress/docs-sidebar.js"
  return 0 if dst.file? && FileUtils.compare_file(src, dst)

  FileUtils.cp(src, dst)
  FileUtils.touch(website_dir / ".vitepress/config.mts")
  1
end

def snapshot
  WATCHED.flat_map { |pattern| Dir.glob(pattern, base: DOCS_ROOT.to_s) }
         .to_h { |file| [file, File.mtime(DOCS_ROOT / file)] }
rescue Errno::ENOENT
  # A file was deleted while scanning, try again on the next poll
  {}
end

def watch(website_dir, server_pid)
  previous = snapshot
  loop do
    sleep POLL_INTERVAL
    abort "❌ The VitePress dev server stopped." if Process.waitpid(server_pid, Process::WNOHANG)

    current = snapshot
    next if current.empty? || current == previous

    changed = (current.keys | previous.keys).reject { |file| current[file] == previous[file] }
    previous = current
    puts "🔄 Change detected in #{changed.first(3).join(", ")}#{"…" if changed.size > 3}, syncing docs ..."
    changes = sync_docs(website_dir)
    changes += sync_sidebar(website_dir)
    puts "   ↪️ #{changes} file(s) updated"
  end
end

def dev(website_dir)
  puts "➡️ Starting VitePress dev server ..."
  # Own process group to stop the whole npm/VitePress tree; stdin is detached, as reading the terminal from a background process group would suspend the server
  server_pid = Process.spawn("npm", "run", "dev", chdir: website_dir.to_s, pgroup: true, in: File::NULL)
  stop = proc do
    Process.kill("TERM", -server_pid)
  rescue Errno::ESRCH
    nil
  end
  trap("INT") { exit }
  trap("TERM") { exit }
  at_exit(&stop)

  puts "👀 Watching #{WATCHED.join(", ")} for changes"
  watch(website_dir, server_pid)
end

def build(website_dir, serve:)
  puts "➡️ Building website ..."
  run!("npm", "run", "build-only", chdir: website_dir)
  puts "✅ Website built into #{website_dir / ".vitepress/dist"}"
  return unless serve

  Dir.chdir(website_dir) { exec("npm", "run", "preview") }
end

check_node_version
website_dir = prepare_website_checkout(update: options[:update])
install_dependencies(website_dir)

puts "➡️ Preparing website with the local docs ..."
run!("ruby", "scripts/prepare-website.rb", "--docs-dir", DOCS_ROOT.to_s, "--skip-downloads", chdir: website_dir)

case options[:command]
when "dev" then dev(website_dir)
when "build" then build(website_dir, serve: options[:serve])
end
