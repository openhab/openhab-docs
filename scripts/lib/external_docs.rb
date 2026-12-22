# frozen_string_literal: true

require "fileutils"

require_relative "process_utils"

# ExternalDocs copies the docs of openHAB projects that maintain them in their own repository.
#
# It is used by fetch-external-content.rb to copy the docs of all repositories, and by fetch-external-doc.rb
# to update the docs of a single repository, e.g. in the stable docs after a release of an app.
module ExternalDocs
  # Where the docs of each repository go:
  # - files: maps files of the docs folder to their target, "*.md" copies all Markdown files into a target folder
  # - exclude: files that are not copied by "*.md"
  # - images: target folder of the images
  # - replaces: existing files that are removed before a single repository is updated, so no outdated ones are left
  SOURCES = {
    "openhabian" => {
      files: { "*.md" => "docs/installation" },
      exclude: ["NEWSLOG.md"],
      images: "docs/installation/images",
      # Images are not replaced, as the images folder also contains images of the main docs
      replaces: ["docs/installation/openhabian*.md"]
    },
    "openhab-android" => {
      files: { "USAGE.md" => "docs/apps/android.md" },
      images: "docs/apps/images",
      replaces: []
    },
    "openhab-garmin" => {
      files: { "USAGE.md" => "docs/apps/garmin/index.md" },
      images: "docs/apps/garmin/images",
      replaces: ["docs/apps/garmin"]
    },
    "openhab-sailfishos" => {
      files: { "USAGE.md" => "docs/apps/sailfishos/index.md" },
      images: "docs/apps/sailfishos/images",
      replaces: ["docs/apps/sailfishos"]
    },
    "openhab-alexa" => {
      files: { "USAGE.md" => "docs/ecosystem/alexa/index.md" },
      images: "docs/ecosystem/alexa/images",
      replaces: ["docs/ecosystem/alexa"]
    },
    "openhab-google-assistant" => {
      files: { "USAGE.md" => "docs/ecosystem/google-assistant/index.md" },
      images: "docs/ecosystem/google-assistant/images",
      replaces: ["docs/ecosystem/google-assistant"]
    }
  }.freeze

  # Files of an images folder that are copied
  IMAGE_EXTENSIONS = %w[.bmp .gif .jpeg .jpg .png .svg .webp].freeze

  # Copies the docs of a repository from its checkout in source_dir to the docs in target_dir.
  # The organization is the one the checkout comes from, it is used for the source and edit links.
  def self.copy(repository, source_dir, target_dir, organization = "openhab")
    source = SOURCES.fetch(repository)
    docs_dir = File.join(source_dir, "docs")
    source_url = ->(file) { "https://github.com/#{organization}/#{repository}/blob/main/docs/#{file}" }

    source[:files].each do |file, target|
      if file.include?("*")
        excluded = source.fetch(:exclude, [])
        copy_glob_safe(File.join(docs_dir, file), File.join(target_dir, target),
                       ->(path) { excluded.include?(File.basename(path)) }, source_url)
      else
        copy_file_safe(File.join(docs_dir, file), File.join(target_dir, target), source_url.call(file))
      end
    end
    copy_dir_safe(File.join(docs_dir, "images"), File.join(target_dir, source[:images]))
    replace_organization(repository, source, target_dir, organization) unless organization == "openhab"
  end

  # The docs may define their source link themselves, which then points to openhab even in a fork
  def self.replace_organization(repository, source, target_dir, organization)
    source[:files].each do |file, target|
      pages = file.include?("*") ? Dir.glob(File.join(target_dir, target, file)) : [File.join(target_dir, target)]
      pages.each do |page|
        content = File.read(page)
        # Only the frontmatter is changed, links in the text are kept
        updated = content.sub(/\A---\n.*?^---$/m) do |frontmatter|
          frontmatter.gsub(%r{^(source|edit): https://github\.com/openhab/#{repository}/}) do
            "#{$1}: https://github.com/#{organization}/#{repository}/"
          end
        end
        File.write(page, updated) unless updated == content
      end
    end
  end

  # Replaces the docs of a repository in target_dir, see copy
  def self.update(repository, source_dir, target_dir, organization = "openhab")
    source = SOURCES.fetch(repository)
    # Branches with the old structure have no docs folder, updating them would add pages that are never built
    raise "No docs folder in #{target_dir}, only the VitePress structure is supported" unless Dir.exist?(File.join(target_dir, "docs"))

    missing = source[:files].keys.select { |file| Dir.glob(File.join(source_dir, "docs", file)).none? { |path| regular_file?(path) } }
    raise "Missing in the docs of #{repository}: #{missing.join(', ')}" unless missing.empty?

    source[:replaces].each do |pattern|
      FileUtils.rm_rf(Dir.glob(File.join(target_dir, pattern)))
    end
    copy(repository, source_dir, target_dir, organization)
  end

  # Symlinks are not followed, as they could point to files outside of the source repository
  def self.regular_file?(path)
    File.file?(path) && !File.symlink?(path)
  end

  def self.copy_file_safe(src, dst, source_url = nil)
    if regular_file?(src)
      FileUtils.mkdir_p(File.dirname(dst))
      if File.extname(src).downcase == ".md" && source_url
        process_markdown(File.dirname(src), File.basename(src), File.dirname(dst), source_url, File.basename(dst))
        puts "    ✔ Processed #{File.basename(src)} -> #{dst}"
      else
        FileUtils.cp(src, dst)
        puts "    ✔ Copied #{File.basename(src)} -> #{dst}"
      end
    else
      warn "    ⚠️ Source file does not exist: #{src}"
    end
  end

  def self.copy_dir_safe(src, dst)
    if Dir.exist?(src) && !File.symlink?(src)
      FileUtils.mkdir_p(dst)
      # "**" does not descend into symlinked folders
      Dir.glob("**/*", base: src).each do |file|
        path = File.join(src, file)
        next if File.directory?(path)

        unless regular_file?(path) && IMAGE_EXTENSIONS.include?(File.extname(file).downcase)
          warn "    ⚠️ Skipped, not an image: #{path}"
          next
        end

        target_file = File.join(dst, file)
        FileUtils.mkdir_p(File.dirname(target_file))
        FileUtils.cp(path, target_file)
      end
      puts "    ✔ Copied directory #{src} -> #{dst}"
    else
      warn "    ⚠️ Source directory does not exist: #{src}"
    end
  end

  def self.copy_glob_safe(pattern, dst_dir, exclude_fn = nil, source_url_fn = nil)
    Dir.glob(pattern).each do |file|
      next unless regular_file?(file)
      next if exclude_fn && exclude_fn.call(file)

      relative_path = File.basename(file)
      target_file = File.join(dst_dir, relative_path)

      FileUtils.mkdir_p(File.dirname(target_file))
      if File.extname(file).downcase == ".md" && source_url_fn
        source_url = source_url_fn.call(relative_path)
        process_markdown(File.dirname(file), File.basename(file), File.dirname(target_file), source_url, File.basename(target_file))
        puts "    ✔ Processed #{File.basename(file)} -> #{target_file}"
      else
        FileUtils.cp(file, target_file)
        puts "    ✔ Copied #{File.basename(file)} -> #{target_file}"
      end
    end
    puts "    ✔ Copied glob #{pattern} -> #{dst_dir}"
  end
end
