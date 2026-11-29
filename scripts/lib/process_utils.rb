# frozen_string_literal: true

require "fileutils"
require "pathname"
require "net/http"
require "uri"
require "json"
require "yaml"

ADDONS_REPO_BRANCH = "main"

def verbose(message)
  puts message if $verbose
end

# Converts a GitHub "blob" URL into the URL of GitHub's web editor for that file, returns nil for other URLs
def github_edit_url(url)
  match = url.match(%r{\A(https://github\.com/[^/\s]+/[^/\s]+)/blob/(.+)\z})
  match && "#{match[1]}/edit/#{match[2]}"
end

# Writes the "edit" frontmatter entry used for the "Edit this page" link, if the source can be edited on GitHub
def put_edit_url(out, source)
  edit_url = github_edit_url(source.strip)
  out.puts "edit: #{edit_url}" if edit_url
end

# Reads the value of a single-line YAML frontmatter entry, falling back to the raw text if it is not valid YAML
def frontmatter_value(line, key)
  value = YAML.safe_load(line)
  (value.is_a?(Hash) && value.key?(key)) ? value[key].to_s : line.sub(/\A#{key}:\s*/, "").chomp
rescue Psych::Exception
  line.sub(/\A#{key}:\s*/, "").chomp
end

# Returns the text of the first level 1 heading outside of code blocks, or nil
def first_heading(lines)
  fence = nil
  lines.each do |line|
    if (match = line.match(/\A\s*(`{3,}|~{3,})/))
      if fence.nil?
        fence = match[1]
      elsif match[1].start_with?(fence)
        fence = nil
      end
    elsif fence.nil? && line.start_with?("# ")
      return line.delete_prefix("# ").strip
    end
  end
  nil
end

# This function converts a "source" file to something looking good in VitePress
def process_markdown(indir, file, outdir, source, outfile = nil)
  in_frontmatter = false
  frontmatter_processed = false
  has_source = false
  existing_source = nil
  og_title = "openHAB"
  og_description = "a vendor and technology agnostic open source automation software for your home"

  input_path = Pathname.new(indir) / file
  output_path = Pathname.new(outdir) / (outfile || file)
  input_path_str = input_path.to_s

  unless input_path.exist?
    verbose "process_markdown: IGNORING (NON-EXISTING): #{input_path}"
    return
  end

  lines = input_path.readlines.map { |line| line.sub(/\r\n\z/, "\n") }
  # Add an empty frontmatter if there is none, so that it is completed below
  line_offset = 0
  unless lines.first&.chomp == "---"
    lines.unshift(+"---\n", +"---\n")
    line_offset = 2
  end
  # Used as OpenGraph title if the frontmatter has no title
  og_title = first_heading(lines) || og_title

  output_path.dirname.mkpath
  output_path.open("w") do |out|
    lines.each.with_index(1 - line_offset) do |line, line_number|
      # Jekyll layouts, still used by external content (e.g. openHABian), would select a non-existing VitePress layout
      next if line =~ /^layout: (documentation|tutorial|developers|intro)/
      next if line =~ /^{% include base.html %}/
      next if line =~ /\{: #/
      next if line =~ /\{::options/
      next if line =~ /TOC/
      next if line =~ /no_toc/

      if in_frontmatter && line =~ /^source:/
        has_source = true
        existing_source = frontmatter_value(line, "source")
      end

      og_title = frontmatter_value(line, "title") if in_frontmatter && line =~ /^title:/
      if in_frontmatter && line =~ /^description:/
        og_description = frontmatter_value(line, "description").gsub("[", "").gsub("]", "").gsub(
          %r{\(http[:/\-0-9A-Za-z.]+\)}, ""
        )
      end

      if line =~ /^---$/
        if !in_frontmatter
          in_frontmatter = true
        elsif !frontmatter_processed
          if has_source
            put_edit_url(out, existing_source)
          elsif source
            # Prefer already present source
            out.puts "source: #{source}"
            put_edit_url(out, source)
          else
            # Try to determine the source
            outdir_parts = outdir.split("/")
            addons_idx = outdir_parts.index("addons")
            if addons_idx
              outdir_parts = outdir_parts[addons_idx..-1]
            end
            outdir_parts[1] = "binding" if outdir_parts[1] == "bindings"
            outdir_parts[1] = "transform" if outdir_parts[1] == "transformations"
            outdir_parts[1] = "io" if outdir_parts[1] == "integrations"
            outdir_parts[1] = "persistence" if outdir_parts[1] == "persistences"
            outdir_parts[1] = "voice" if outdir_parts[1] == "voices"
            outdir_parts[1] = "ui" if outdir_parts[1] == "uis"
            if outdir_parts[0] == "addons"
              addon_type = outdir_parts[1]
              addon = outdir_parts[2]
              source = ""
              if addon_type == "ui"
                puts "    (add-on type is ui)"
                source = "https://github.com/openhab/openhab-webui/blob/#{ADDONS_REPO_BRANCH}/bundles/org.openhab.ui.#{addon}/README.md"
              elsif addon == "zigbee"
                puts "    (add-on is zigbee)"
                source = "https://github.com/openhab/org.openhab.binding.zigbee/blob/#{ADDONS_REPO_BRANCH}/org.openhab.binding.zigbee/README.md"
              elsif addon == "zwave" && input_path_str !~ /things/
                puts "    (add-on is zwave)"
                source = "https://github.com/openhab/org.openhab.binding.zwave/blob/#{ADDONS_REPO_BRANCH}/README.md"
              elsif input_path_str !~ /things/
                source = "https://github.com/openhab/openhab-addons/blob/#{ADDONS_REPO_BRANCH}/bundles/org.openhab.#{addon_type}.#{addon}/README.md"
              end

              if source != ""
                out.puts "source: #{source}"
                put_edit_url(out, source)
              end

              # For sub-bundles, set the "prev" link to the main add-on
              out.puts "prev: ../#{addon.split(".")[0]}/" if addon.include?(".")

              # Prev link to the main binding doc for zwave/doc/things.md
              out.puts "prev: ../" if addon == "zwave" && outdir.end_with?("/doc") && input_path.basename.to_s == "things.md"
            end
          end

          # Add OpenGraph tags (JSON strings are valid YAML scalars, so they are used for quoting)
          out.puts "head:"
          { "og:title" => og_title, "og:description" => og_description }.each do |property, content|
            out.puts "  - - meta"
            out.puts "    - property: #{property}"
            out.puts "      content: #{content.strip.to_json}"
          end

          in_frontmatter = false
          frontmatter_processed = true
        end
      end

      # Remove collapsibles in Linux install document and replace them by regular headings
      next if line =~ /include collapsible/ && input_path_str =~ /linux/

      line = "##### #{line}" if line =~ /^Apt Based Systems/ && input_path_str =~ /linux/
      line = "##### #{line}" if line =~ /^Yum or Dnf Based Systems/ && input_path_str =~ /linux/
      line = "##### #{line}" if line =~ /^Systems based on/ && input_path_str =~ /linux/

      # Expand <!--list-subs--> comments with a list of links
      # (https://github.com/eclipse/smarthome/issues/5571)
      if line =~ /<!--\s*list-subs\s*-->/
        addon_path = input_path.dirname
        sub_addons = get_sub_addons(addon_path)
        sub_addons.each do |name, title|
          out.puts "- [#{title}](../#{name}/)"
        end
        next
      end

      # Log replacements so we know which files need to be fixed in the source
      log_replace = lambda do |pattern, replacement|
        column = line.index(pattern)
        next if line.gsub!(pattern, replacement).nil?

        from = UI.colorize(pattern.inspect, :red)
        to = UI.colorize(replacement, :green)
        # Build a clickable link in supported terminals
        location = UI.colorize("#{input_path}:#{line_number}:#{column + 1}", :cyan)
        puts "    (replacing #{from} -> #{to} in #{location})"
      end

      # Replace links to generated docs in ZWave's things.md by links to the internal viewer
      line.gsub!(%r{]\((.*)/(.*)\)}, '](../thing.html?manufacturer=\1&file=\2)') if input_path.fnmatch?("*/zwave/doc/things.md")

      # Misc replaces (relative links, remove placeholder interpreted as custom tags)

      # Normal replacements, no logging needed
      line.gsub!("{{base}}/", "./docs/")
      line.gsub!("](doc/", "](./doc/")
      line.gsub!("(images/", "(./images/")
      line.gsub!("src=\"images/", "src=\"./images/")
      line.gsub!("]:images/", "]:./images/")
      line.gsub!("<BR>", "<BR/>")
      line.gsub!("(diagrams/", "(./diagrams/")
      line.gsub!("./docs/", "/docs/")
      line.gsub!(%r{https?://(?:www\.)?openhab\.org/docs/}, "/docs/")

      # Log these replacements as they indicate issues in the source that should be fixed
      log_replace.call(%r{https?://docs\.openhab\.org/addons/uis/habpanel/readme\.html}, "/docs/ui/habpanel/habpanel.html")
      log_replace.call(%r{https?://docs\.openhab\.org/addons/uis/basic/readme\.html}, "/addons/ui/basic/")
      log_replace.call(%r{https?://docs\.openhab\.org/addons/(.*)/(.*)/readme\.html}, '/addons/\1/\2/')
      log_replace.call(%r{https?://docs\.openhab\.org/}, "/docs/")
      log_replace.call("/addons/io/", "/addons/integrations/")
      log_replace.call("./docs/tutorials/beginner/", "/docs/tutorial/")
      log_replace.call("<activeState>", '\<activeState\>')
      log_replace.call("<passiveState>", '\<passiveState\>')
      log_replace.call("(?<!`)<dimension>(?!`)", '\<dimension\>')
      # line = line.gsub("<TransformProgram>", '\<TransformProgram\>')  # fixed in source
      # line = line.gsub("<FlahshbriefingDeviceID>", "`<FlahshbriefingDeviceID>`") if file =~ /amazonechocontrol/ # already fixed in source - also misspelling fixed
      # line = line.gsub("<SerialNumber>", "&lt;SerialNumber&gt;") if file =~ /airvisualnode/ # already fixed in source
      # line = line.gsub("<version>", "&lt;version&gt;") if file =~ /caldav/ # binding no longer exists
      # replace.call("by <step>", "by `<step>`") if file =~ /ipx8001/ # binding no longer exists
      log_replace.call("'<package name>:<widget ID>'", "`<package name>:<widget ID>`") if input_path_str =~ /lametrictime/
      log_replace.call("<mac address of bridge>", "`<mac address of bridge>`") if input_path_str =~ /milight/
      log_replace.call("<mac>", "`<mac>`") if input_path_str =~ /milight/
      log_replace.call("<type of bulb>", "`<type of bulb>`") if input_path_str =~ /milight/
      log_replace.call("<IP-Address of bridge>", "`<IP-Address of bridge>`") if input_path_str =~ /milight/
      log_replace.call("<bulb>", "`<bulb>`") if input_path_str =~ /milight/
      log_replace.call("<zone>", "`<zone>`") if input_path_str =~ /milight/
      log_replace.call("[](", "[here](") if input_path_str =~ /powermax1/
      log_replace.call("<n>", "&lt;n&gt;") if input_path_str =~ /rfxcom/
      log_replace.call(" <value> ", " &lt;value&gt; ") if input_path_str =~ /zibase/
      log_replace.call("<username>", "&lt;username&gt;") if input_path_str =~ /zoneminder/
      log_replace.call("<password>", "&lt;password&gt;") if input_path_str =~ /zoneminder/
      log_replace.call("<yourzmip>", "&lt;yourzmip&gt;") if input_path_str =~ /zoneminder/
      log_replace.call(" <chatId> ", " &lt;chatId&gt; ") if input_path_str =~ /telegram/
      log_replace.call(" <token> ", " &lt;token&gt; ") if input_path_str =~ /telegram/
      log_replace.call("<regular expression>", '\<regular expression\>')
      log_replace.call('src="images/', 'src="./images/') if output_path.to_s =~ /apps/
      log_replace.call("](/images/", "](./images/") if output_path.to_s =~ /google-assistant/

      log_replace.call(/\{:(style|target).*\}/, "") # Jekyll inline attributes syntax not supported

      out.puts line
    end

    # Add the component for the edit link
    out.puts
    out.puts "<EditPageLink/>"
  end
end

#
# Moves files recursively from src to dst, passing each .md file through process_markdown.
#
# @param src [String, Pathname] the source directory to copy from
# @param dst [String, Pathname] the destination directory to copy to
# @param source_root [String, nil] the GitHub URL prefix used for edit links
# @param process_md [Boolean] whether to process markdown files (true) or just copy them directly (false)
# @yield [Pathname] an optional block to filter which files to process (receives the Pathname of each file)
# @yieldreturn [Boolean] whether to process the file (true) or skip it (false)
#
def process_directory(src:, dst:, source_root: nil, &block)
  source = Pathname(src)
  destination = Pathname(dst)
  pattern = source / "**" / "*"

  Pathname.glob(pattern).sort.each do |path|
    next if block && !block.call(path)

    relative = path.relative_path_from(source)
    output_path = destination.join(relative)

    if path.directory?
      output_path.mkpath
      next
    end
    output_dir = output_path.dirname

    source_path = if source_root
                    File.join(source_root, relative.to_s).tr("\\", "/") # Ensure URL uses forward slashes
                  end

    if path.extname.downcase == ".md"
      verbose "   ➡️ #{relative}"
      # Pathname objects can usually be passed to methods expecting strings
      process_markdown(path.dirname.to_s, path.basename.to_s, output_dir.to_s, source_path)
    else
      # Use join for the final destination file path
      FileUtils.cp(path, output_dir.join(path.basename))
    end
  end
end

# Get a list of sub-addons to transform them into links
def get_sub_addons(parent_addon_path)
  sub_addons = []
  parent_addon_name = parent_addon_path.basename
  parent_addon_path.dirname.glob("#{parent_addon_name}.*/index.md") do |sub_readme|
    sub_addon_id = sub_readme.dirname.basename.to_s
    header_line = sub_readme.each_line.find { |line| line.start_with?("# ") }
    next unless header_line

    title = header_line.delete_prefix("# ").strip
    verbose "    ➡️ expanding list of sub-addons: #{sub_addon_id}: #{title}"
    sub_addons << [sub_addon_id, title]
  end

  sub_addons
end

#
# Simple utility to colorize terminal output for better visibility
#
module UI
  COLORS = {
    red: 31, green: 32, yellow: 33, blue: 34,
    magenta: 35, cyan: 36, white: 37
  }

  def self.colorize(text, color_name)
    color_code = COLORS.fetch(color_name, 37) # Default to white
    "\e[#{color_code}m#{text}\e[0m"
  end
end

def download_github_release_asset(repo, tag, asset_name, dest_path)
  url = "https://github.com/#{repo}/releases/download/#{tag}/#{asset_name}"
  puts "  Fetching #{asset_name} from GitHub release #{tag}..."

  uri = URI(url)
  limit = 5
  while limit > 0
    response = Net::HTTP.get_response(uri)
    case response
    when Net::HTTPSuccess
      FileUtils.mkdir_p(File.dirname(dest_path))
      File.write(dest_path, response.body)
      puts "  ✔ Saved #{asset_name} to #{dest_path}"
      return true
    when Net::HTTPRedirection
      location = response['location']
      uri = URI(location)
      limit -= 1
    when Net::HTTPNotFound
      warn "  ⚠️ Asset #{asset_name} not found in release #{tag} (HTTP 404)"
      return false
    else
      warn "  ⚠️ HTTP Error: #{response.code} #{response.message} for #{url}"
      return false
    end
  end
  warn "  ⚠️ Too many redirects trying to download #{asset_name}"
  false
end
