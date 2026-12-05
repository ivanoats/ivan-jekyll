# frozen_string_literal: true

# bundle exec ruby test/compare_theme_builds.rb BASELINE_SITE CANDIDATE_SITE
require 'json'
require 'nokogiri'
require 'pathname'

def meta_tags(head)
  head.css('meta[property], meta[name="description"], meta[name="author"]').to_h do |meta|
    [meta['property'] || meta['name'], meta['content']]
  end
end

def metadata(head)
  fields = meta_tags(head)
  head.css('link[rel="canonical"], link[rel="prev"], link[rel="next"], link[rel="alternate"]').each do |link|
    fields[link['rel']] = link['href']
  end
  fields['title'] = head.at_css('title')&.text
  fields['schema'] = head.css('script[type="application/ld+json"]').map { |node| JSON.parse(node.text) }
  fields
end

def inventory(root)
  root.glob('**/*.html').to_h do |file|
    doc = Nokogiri::HTML5(file.read)
    path = file.relative_path_from(root).to_s
    fields = metadata(doc.at_css('head'))
    if path.start_with?('blog/')
      links = doc.css('.entries-list .archive__item-title a, .post-summary h2 a')
      fields['posts'] = links.map { |link| link['href'] }
    end
    [path, fields]
  end
end

def xml_values(root, file, xpath)
  Nokogiri::XML((root / file).read).remove_namespaces!.xpath(xpath).map(&:to_xml)
end

abort 'Expected two built site directories' unless ARGV.size == 2
baseline, candidate = ARGV.map { |arg| Pathname(arg) }
before, after = [baseline, candidate].map { |root| inventory(root) }
abort 'Empty baseline' if before.empty?
abort 'Published HTML paths changed' unless before.keys.sort == after.keys.sort
before.each do |path, fields|
  fields.merge(after.fetch(path)).each_key do |key|
    abort "#{path}: #{key} changed" unless fields[key] == after.fetch(path)[key]
  end
  doc = Nokogiri::HTML5((candidate / path).read)
  next unless fields['canonical']

  css = doc.css('link[rel="stylesheet"]').map { |node| node['href'] }
  fingerprint = %r{\A/assets/css/main\.[a-f0-9]{12}\.css\z}
  abort "#{path}: missing fingerprint" unless css.one? { |href| href.match?(fingerprint) }
  assets = css + doc.css('script[src]').map { |node| node['src'] }
  assets.grep(%r{\A/assets/}).each do |asset|
    abort "#{path}: missing #{asset}" unless (candidate / asset.delete_prefix('/')).file?
  end
end
{ 'feed.xml' => '//entry', 'sitemap.xml' => '//loc' }.each do |file, xpath|
  abort "#{file} changed" unless xml_values(baseline, file, xpath) == xml_values(candidate, file, xpath)
end
puts "#{before.size} HTML paths matched, including page metadata, blog listings, feed entries and sitemap URLs."
