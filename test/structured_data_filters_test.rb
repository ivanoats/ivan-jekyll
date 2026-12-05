# frozen_string_literal: true

require 'jekyll'
require 'minitest/autorun'
require_relative '../_plugins/structured_data_filters'

class StructuredDataFiltersTest < Minitest::Test
  def test_rendered_text_round_trips_through_an_html_script_element
    rendered = 'Maps &amp; charts &copy; &#x2605; &amp;amp; &lt;/ScRiPt&gt; &quot;quoted&quot;'
    expected = 'Maps & charts © ★ &amp; </ScRiPt> "quoted"'
    template = Liquid::Template.parse(<<~HTML)
      <script type="application/ld+json">{"description":{{ text | decoded_html_text | jsonify_for_script }}}</script>
    HTML
    fragment = Nokogiri::HTML5.fragment(template.render!('text' => rendered))
    script = fragment.at_css('script')

    refute_includes script.text, '<'
    assert_equal expected, JSON.parse(script.text).fetch('description')
  end
end
