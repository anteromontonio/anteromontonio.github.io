# {% bibliography_ydnt [options] %}: the {% bibliography %} tag of jekyll-scholar for the
# compact reference list (_layouts/bib_compact.liquid). Two differences:
#
# - Sorted like biblatex's ydnt scheme: year descending, then author names, then title
#   (both ascending). jekyll-scholar takes its sort only from _config.yml
#   (scholar.sort_by), which the full publication list keeps.
# - Each entry's template gets `number`, its position counted from the end of its
#   section (the oldest entry is 1, the newest n, so numbers stay fixed as entries are
#   added), and `section`, the section it is in (the entry type after type_aliases).
#
# All other options are those of {% bibliography %}.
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

      # called once per section (group) with that section's entries
      def render_items(items)
        @section_size = items.compact.size
        super
      end

      def reference_data(entry, index = nil)
        data = super
        data["number"] = @section_size - index + 1 if index && @section_size
        data["section"] = group_value("type", entry)
        data
      end
    end
  end
end

Liquid::Template.register_tag("bibliography_ydnt", Jekyll::Scholar::BibliographyYdntTag)
