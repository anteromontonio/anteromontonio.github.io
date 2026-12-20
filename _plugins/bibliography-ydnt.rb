# {% bibliography_ydnt [options] %}: the {% bibliography %} tag of jekyll-scholar, sorted
# like biblatex's ydnt scheme: year descending, then author names, then title (both
# ascending). jekyll-scholar takes its sort only from _config.yml (scholar.sort_by), which
# the full publication list keeps; this tag is for the compact reference list
# (_layouts/bib_compact.liquid). All other options are those of {% bibliography %}.
require "jekyll/scholar"

module Jekyll
  class Scholar
    class BibliographyYdntTag < BibliographyTag
      # 'name' is jekyll-scholar's key for author (or editor, ...), lower-cased
      def sort_keys
        %w[year name title]
      end

      def sort_order
        %w[descending ascending ascending]
      end
    end
  end
end

Liquid::Template.register_tag("bibliography_ydnt", Jekyll::Scholar::BibliographyYdntTag)
