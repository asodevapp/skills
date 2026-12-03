#!/usr/bin/env bash
set -euo pipefail

ruby <<'RUBY'
require "json"
require "yaml"
require "pathname"

# Skill files are UTF-8; do not depend on the shell locale (LANG may be unset).
Encoding.default_external = Encoding::UTF_8

skill_dirs = Dir["skills/*"].select { |path| File.directory?(path) }.sort
abort "No skill directories found." if skill_dirs.empty?

failures = []

required_tool_files = [
  "tools/aso-dev-data-mcp.md",
  "tools/aso-dev-local-mcp.md",
  "tools/asodev-product-surface-map.md",
  "tools/asodev-public-api.md"
]

required_tool_files.each do |file|
  if !File.file?(file)
    failures << "#{file}: missing repository tool reference"
  elsif File.read(file).strip.empty?
    failures << "#{file}: repository tool reference is empty"
  end
end

skill_dirs.each do |dir|
  file = File.join(dir, "SKILL.md")
  unless File.file?(file)
    failures << "#{dir}: missing SKILL.md"
    next
  end

  text = File.read(file)
  parts = text.split(/^---\s*$/, 3)
  if !text.start_with?("---\n") || parts.length < 3 || parts[1].to_s.strip.empty?
    failures << "#{file}: missing YAML frontmatter"
    next
  end

  begin
    frontmatter = YAML.safe_load(parts[1])
  rescue Psych::SyntaxError => e
    failures << "#{file}: invalid YAML frontmatter: #{e.message}"
    next
  end
  unless frontmatter.is_a?(Hash)
    failures << "#{file}: YAML frontmatter must be a mapping"
    next
  end

  name = frontmatter["name"]
  description = frontmatter["description"]
  folder = File.basename(File.dirname(file))
  body = parts[2].to_s.strip

  unless description.is_a?(String) && !description.strip.empty? && description.length <= 1024
    failures << "#{file}: description must contain text and be at most 1024 characters"
  end
  failures << "#{file}: name must match folder (#{name.inspect} != #{folder.inspect})" if name != folder
  unless name.is_a?(String) && name.length <= 64 && name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/)
    failures << "#{file}: name must use 1 to 64 lowercase letters, digits, or single hyphen separators"
  end
  failures << "#{file}: body is empty" if body.empty?
end

readme_entries = File.read("README.md").scan(/\]\((skills\/[^)]+\/SKILL\.md)\)/).flatten
expected_entries = skill_dirs.map { |dir| File.join(dir, "SKILL.md") }
(expected_entries - readme_entries).each { |path| failures << "README.md: missing skill link to #{path}" }
(readme_entries - expected_entries).uniq.each { |path| failures << "README.md: unknown skill link to #{path}" }

def read_manifest(path, failures)
  unless File.file?(path)
    failures << "#{path}: missing manifest"
    return
  end
  manifest = JSON.parse(File.read(path))
  return manifest if manifest.is_a?(Hash)

  failures << "#{path}: manifest must be an object"
  nil
rescue JSON::ParserError => e
  failures << "#{path}: invalid JSON: #{e.message}"
  nil
end

def skill_paths(value, location, failures)
  paths = value.is_a?(Array) ? value : [value]
  paths.flat_map do |path|
    unless path.is_a?(String) && (path == "." || path.start_with?("./")) &&
           !path.split("/").include?("..") && File.directory?(path)
      failures << "#{location}: expected a relative skill directory, got #{path.inspect}"
      next []
    end
    directory = Pathname.new(path).cleanpath.to_s
    next [directory] if File.file?(File.join(directory, "SKILL.md"))
    skills = Dir.children(directory).sort.select { |name| File.file?(File.join(directory, name, "SKILL.md")) }
    failures << "#{location}: no skills found in #{path}" if skills.empty?
    skills.map { |name| File.join(directory, name) }
  end
end

marketplace_files = ["marketplace.json", ".claude-plugin/marketplace.json"]
if marketplace_files.all? { |path| File.file?(path) } &&
   File.read(marketplace_files[0]) != File.read(marketplace_files[1])
  failures << "#{marketplace_files[1]} must mirror #{marketplace_files[0]}"
end

marketplace_files.each do |file|
  manifest = read_manifest(file, failures)
  next unless manifest

  failures << "#{file}: missing name" if manifest["name"].to_s.empty?
  owner = manifest["owner"]
  failures << "#{file}: missing owner.name" unless owner.is_a?(Hash) && !owner["name"].to_s.empty?
  metadata = manifest["metadata"]
  version = manifest["version"] || (metadata["version"] if metadata.is_a?(Hash))
  failures << "#{file}: missing version" if version.to_s.empty?
  plugins = manifest["plugins"]
  unless plugins.is_a?(Array) && !plugins.empty?
    failures << "#{file}: plugins must be a non-empty array"
    next
  end

  plugins.each_with_index do |plugin, index|
    location = "#{file}: plugins[#{index}]"
    unless plugin.is_a?(Hash)
      failures << "#{location} must be an object"
      next
    end
    source = plugin["source"]
    failures << "#{location}.source is required" if source.to_s.empty?
    if source.is_a?(String) && source.start_with?("./") && !File.directory?(source)
      failures << "#{location}.source references missing directory #{source}"
    end
    next unless plugin.key?("skills") && [".", "./"].include?(source)

    included = skill_paths(plugin["skills"], "#{location}.skills", failures)
    (skill_dirs - included).each { |dir| failures << "#{location}.skills omits #{dir}" }
  end
end

plugin_file = ".claude-plugin/plugin.json"
plugin = read_manifest(plugin_file, failures)
if plugin
  failures << "#{plugin_file}: missing name" if plugin["name"].to_s.empty?
  failures << "#{plugin_file}: missing version" if plugin["version"].to_s.empty?
  skill_paths(plugin["skills"], "#{plugin_file}: skills", failures) if plugin.key?("skills")
end

if failures.empty?
  puts "All skills look valid."
else
  warn failures.join("\n")
  exit 1
end
RUBY
