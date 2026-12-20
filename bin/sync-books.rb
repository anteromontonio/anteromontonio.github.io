#!/usr/bin/env ruby
# frozen_string_literal: true

# Build the /books/ shelf from the Obsidian vault's book notes.
#
# Reads every note in BOOKS_DIR (default: the vault's 3_Resources/Bookshelf/Books) and writes
#   _data/books.yml                       the shelf, read by _layouts/book-shelf.liquid
#   assets/img/book_covers/<slug>.webp    each cover, downloaded once and shrunk to 300px
#
# Published: readingStatus Reading, Read and UpNext. Skipped: ToRead, Paused, and any note
# with `website: false` in its properties. Only what the page shows is written: title,
# authors, status, the year read (last of readYears, else the finished date's
# year), your rating and the Goodreads link. No dates, formats, notes or quotes.
#
# Requires ImageMagick (`magick`) for the covers. Ruby standard library only.
# Usage (from the repo root):
#   bin/sync-books.rb             update the data and fetch missing covers
#   bin/sync-books.rb --refresh   download every cover again
# Then review `git diff _data/books.yml` and commit.

require "yaml"
require "date"
require "net/http"
require "uri"
require "fileutils"
require "tempfile"

BOOKS_DIR = ENV.fetch(
  "BOOKS_DIR",
  File.expand_path("~/Library/Mobile Documents/iCloud~md~obsidian/Documents/ThePensive/3_Resources/Bookshelf/Books")
)
ROOT = File.expand_path("..", __dir__)
DATA = File.join(ROOT, "_data", "books.yml")
COVERS = File.join(ROOT, "assets", "img", "book_covers")
PUBLISHED = { "Reading" => "reading", "UpNext" => "upnext", "Read" => "read" }.freeze
COVER_WIDTH = 300
REFRESH = ARGV.include?("--refresh")

abort "No book notes in #{BOOKS_DIR} (set BOOKS_DIR)" unless Dir.exist?(BOOKS_DIR)
abort "ImageMagick's `magick` is needed for the covers" unless system("command -v magick > /dev/null 2>&1")

def front_matter(path)
  text = File.read(path, encoding: "UTF-8")
  yaml = text[/\A---\s*\n(.*?)\n---\s*$/m, 1] or return nil
  YAML.safe_load(yaml, permitted_classes: [Date, Time]) || {}
rescue Psych::Exception => e
  warn "skip #{File.basename(path)}: #{e.message}"
  nil
end

def blank?(value) = value.nil? || value.to_s.strip.empty?

# "[[George Orwell]]" -> "George Orwell", "[[Path/Name|Shown]]" -> "Shown"
def plain(text) = text.to_s.gsub(/\[\[([^\]|]+\|)?([^\]]+)\]\]/) { Regexp.last_match(2).split("/").last }.strip

def slug_for(path)
  File.basename(path, ".md")
      .unicode_normalize(:nfkd).encode("ASCII", undef: :replace, replace: "")
      .gsub(/([a-z\d])([A-Z])/, '\1-\2').downcase
      .gsub(/[^a-z0-9]+/, "-").gsub(/\A-|-\z/, "")
end

def fetch(url, limit = 5)
  raise "too many redirects" if limit.zero?

  uri = URI(url)
  Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", open_timeout: 10, read_timeout: 20) do |http|
    response = http.get(uri.request_uri, "User-Agent" => "Mozilla/5.0 (compatible; book-cover-sync)")
    case response
    when Net::HTTPSuccess then response.body
    when Net::HTTPRedirection then fetch(URI.join(url, response["location"]).to_s, limit - 1)
    else raise "HTTP #{response.code}"
    end
  end
end

def save_cover(url, out)
  Tempfile.create(["cover", File.extname(URI(url).path)]) do |tmp|
    tmp.binmode
    tmp.write(fetch(url))
    tmp.flush
    system("magick", tmp.path, "-resize", "#{COVER_WIDTH}x>", "-strip", "-quality", "72", out) or raise "magick failed"
  end
  true
rescue StandardError => e
  warn "  no cover (#{e.message}): #{url}"
  false
end

FileUtils.mkdir_p(COVERS)
books = []

Dir[File.join(BOOKS_DIR, "*.md")].sort.each do |path|
  fm = front_matter(path) or next
  status = PUBLISHED[Array(fm["readingStatus"]).first.to_s] or next
  next if fm["website"] == false

  slug = slug_for(path)
  years = Array(fm["readYears"]).map(&:to_s).reject(&:empty?)
  finished = fm["finished"].is_a?(Date) ? fm["finished"] : nil
  started = fm["started"].is_a?(Date) ? fm["started"] : nil

  cover = File.join(COVERS, "#{slug}.webp")
  if !blank?(fm["cover"]) && (REFRESH || !File.exist?(cover))
    puts "cover: #{plain(fm['title'])}"
    save_cover(fm["cover"].to_s, cover)
  end

  book = {
    "slug" => slug,
    "title" => plain(fm["title"]),
    "authors" => Array(fm["author"]).map { |a| plain(a) }.reject(&:empty?),
    "status" => status,
    "year" => status == "read" ? (years.max || finished&.year&.to_s) : nil,
    "rating" => blank?(fm["rating"]) ? nil : fm["rating"].to_s.to_f.round.clamp(1, 5),
    "url" => blank?(fm["goodreads"]) ? nil : fm["goodreads"].to_s,
    "cover" => File.exist?(cover) ? "/assets/img/book_covers/#{slug}.webp" : nil
  }.compact
  # sort keys: newest finished / started first, then title (not written to the data file)
  books << [book, finished || started || Date.new(1900), book["title"].downcase]
end

order = { "reading" => 0, "upnext" => 1, "read" => 2 }
books.sort_by! { |b, date, title| [order[b["status"]], -(b["year"] || "0").to_i, -date.jd, title] }
shelf = books.map(&:first)

# covers of books that left the shelf
kept = shelf.filter_map { |b| b["cover"] && File.basename(b["cover"]) }
(Dir.children(COVERS).select { |f| f.end_with?(".webp") } - kept).each do |f|
  puts "remove cover: #{f}"
  File.delete(File.join(COVERS, f))
end

header = <<~YAML
  # Generated by bin/sync-books.rb from the vault's book notes; edit the notes, not this file.
  # Order: reading, up next, then read books by year (newest first).
YAML
File.write(DATA, header + shelf.to_yaml(line_width: -1).sub(/\A---\n/, ""))

counts = shelf.group_by { |b| b["status"] }.transform_values(&:size)
puts "#{DATA.sub("#{ROOT}/", '')}: #{shelf.size} books #{counts}, #{kept.size} covers"
