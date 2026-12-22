# frozen_string_literal: true

# Updates the docs that come from a single external repository, using checkouts of this repository and of the docs.
# Used by .github/workflows/fetch_external_docs_reusable.yml to update the stable docs, e.g. after a release of an app.

require_relative "lib/external_docs"

repository, source_dir, target_dir, organization = ARGV

unless (3..4).cover?(ARGV.size) && ExternalDocs::SOURCES.key?(repository) && Dir.exist?(source_dir) && Dir.exist?(target_dir)
  abort "Usage: ruby scripts/fetch-external-doc.rb <repository> <checkout of the repository> <checkout of the docs> [organization]\n" \
        "Repositories: #{ExternalDocs::SOURCES.keys.join(', ')}"
end

ExternalDocs.update(repository, source_dir, target_dir, organization || "openhab")
