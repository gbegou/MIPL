require "yaml"
require "fileutils"
require "tmpdir"
require "open3"

def git(*args)
  out, status = Open3.capture2("git", *args)
  abort "git failed: #{args.join(' ')}" unless status.success?
  out
end

preview = ARGV.include?("--preview")
root = File.expand_path("_site")
base = ENV.fetch("SITE_BASEURL", "/MIPL")
tags = git("tag", "--merged", "origin/main").lines.map(&:strip).grep(/\Av\d+\.\d+(?:\.\d+)?\z/).sort_by { |t| t[1..].split(".").map(&:to_i) }.reverse
tags.unshift("draft") if preview
tags << "preview-test" if preview && ENV["GITHUB_EVENT_NAME"] == "pull_request" && tags.length == 1
abort "No release tags" if tags.empty?
refs = tags.to_h { |t| [t, (t == "draft" || t.start_with?("preview")) ? "HEAD" : t] }
versions = tags.map do |t|
  paths = git("ls-tree", "-r", "--name-only", refs[t], "docs").lines.map(&:strip)
  {"name" => t, "pages" => paths.grep(/\Adocs\/[^\/]+\.md\z/).map { |p| "/" + File.basename(p, ".md") + ".html" }}
end
FileUtils.rm_rf(root)
tags.each do |tag|
  Dir.mktmpdir do |dir|
    system("git archive #{refs[tag]} docs | tar -x -C #{dir}", exception: true)
    source = File.join(dir, "docs")
    # Markdown without front matter is otherwise copied verbatim by Jekyll.
    Dir.glob(File.join(source, "*.md")).each do |path|
      text = File.read(path)
      text = "---\nlayout: default\n---\n" + text unless text.start_with?("---\n")
      text = text.gsub(/\]\(([\w-]+)\.md(?=[)#])/, '](\1.html')
      File.write(path, text)
    end
    # Generate homepage includes from the canonical Markdown pages.
    if File.read(File.join(source, "index.md")).include?("include specification/")
      includes = File.join(source, "_includes", "specification")
      FileUtils.mkdir_p(includes)
      %w[glossary principles credit-system reference-policy formalism adoption].each do |name|
        next unless File.exist?(File.join(source, "#{name}.md"))
        body = File.read(File.join(source, "#{name}.md"))
        body = body.sub(/\A---\n.*?\n---\n/m, "")
        body = body.gsub(/^Version 0\.3\n\n/, "")
        body = body.gsub(/^(#+)( )/) { "#" + $1 + $2 }
        File.write(File.join(includes, "#{name}.md"), body)
      end
    end
    FileUtils.mkdir_p(File.join(source, "_data"))
    File.write(File.join(source, "_data", "versions.yml"), versions.to_yaml)
    [tag, *(tag == tags.first ? [""] : [])].each do |prefix|
      config = {"baseurl" => [base, prefix].reject(&:empty?).join("/"), "version_root" => base, "release_version" => tag}
      extra = File.join(dir, "release.yml")
      File.write(extra, config.to_yaml)
      Dir.mktmpdir do |destination|
        system("bundle", "exec", "jekyll", "build", "--source", source, "--destination", destination, "--config", "#{source}/_config.yml,#{extra}", exception: true)
        target = File.join(root, prefix)
        FileUtils.mkdir_p(target)
        FileUtils.cp_r(Dir.glob(File.join(destination, "*"), File::FNM_DOTMATCH).reject { |p| [".", ".."].include?(File.basename(p)) }, target)
      end
    end
  end
end
