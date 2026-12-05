# frozen_string_literal: true

require 'nokogiri'

# Filters for JSON-LD embedded in HTML.
module StructuredDataFilters
  def decoded_html_text(rendered_text)
    Nokogiri::HTML5.fragment(rendered_text).text
  end

  def jsonify_for_script(value)
    # Escape every opening angle bracket after serialization. JSON readers
    # recover the original text, and the HTML parser sees only script data.
    jsonify(value).gsub('<', '\\u003c')
  end
end

Liquid::Template.register_filter(StructuredDataFilters)
