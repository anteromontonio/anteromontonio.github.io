# Inline SVG icons (_includes/icon.liquid) can appear many times on one page: social links,
# a Google Scholar badge per publication, and so on. Keep the first copy of each icon and
# replace later copies with a <use> reference to it, so the HTML carries every path once.
#
# Runs after rendering, so it also catches icons rendered from separate templates
# (e.g. each jekyll-scholar bibliography entry).
module Jekyll
  module DedupeSvgIcons
    ICON = %r{<svg class="icon icon-([a-z0-9-]+)"([^>]*)>(.*?)</svg>}m

    def self.process(doc)
      return unless doc.output_ext == ".html" && doc.output&.include?('class="icon icon-')

      seen = {}
      doc.output = doc.output.gsub(ICON) do
        name, attrs, body = Regexp.last_match(1), Regexp.last_match(2), Regexp.last_match(3)
        if seen[name]
          # attrs carry fill/stroke, which the <use> clone inherits from this <svg>
          %(<svg class="icon icon-#{name}"#{attrs}><use href="#icon-#{name}"/></svg>)
        else
          seen[name] = true
          %(<svg class="icon icon-#{name}"#{attrs}><g id="icon-#{name}">#{body}</g></svg>)
        end
      end
    end
  end
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  Jekyll::DedupeSvgIcons.process(doc)
end
