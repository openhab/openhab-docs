# frozen_string_literal: true

# Updates the docs that come from a single external repository, using checkouts of this repository and of the docs.
# Used by .github/workflows/fetch_external_docs_reusable.yml to update the stable docs, e.g. after a release of an app.

require_relative "lib/external_docs"

repository, source_dir, target_dir = ARGV

unless ARGV.size == 3 && ExternalDocs::SOURCES.key?(repository) && Dir.exist?(source_dir) && Dir.exist?(target_dir)
  abort "Usage: ruby scripts/fetch-external-doc.rb <repository> <checkout of the repository> <checkout of the docs>\n" \
        "Repositories: #{ExternalDocs::SOURCES.keys.join(', ')}"
end

ExternalDocs.update(repository, source_dir, target_dir)
