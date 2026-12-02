# Strips site-only fields from the BibTeX shown on the publications page.
module Jekyll
  module HideCustomBibtex
    FIELDS = %w[abbr bibtex_show selected html pdf code supp blog poster slides website abstract].freeze

    def hide_custom_bibtex(input)
      FIELDS.reduce(input.to_s) do |text, field|
        text.gsub(/^\s*#{field}\s*=\s*\{.*\},?\s*$\n/, '')
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
