#!/usr/bin/env ruby
# frozen_string_literal: true

# Two-way sync of the site's Markdown content with the Obsidian vault, so pages, posts and news
# can be written in Obsidian (the successor of ~/.local/bin/pushToWebsite).
#
# The vault folder (default ThePensive/2_Areas/website, or VAULT_DIR) mirrors the repo's content
# folders: vault _posts/en-gb/x.md <-> repo _posts/en-gb/x.md, and the same for _news, _pages
# and _projects. Files are copied, not linked: iCloud Drive drops symlinks.
#
# Which side wins is decided by content, never by modification times (iCloud and Obsidian rewrite
# those). The script remembers every file's content at the last sync (.git/vault-sync.json: local,
# never committed) and copies a file that changed on one side only. A file changed on both sides
# is a CONFLICT and is left alone: compare the two copies, then settle it with --prefer.
# On the first run nothing is remembered yet: a vault copy that is an older committed version of
# the repo file is out of date and the repo copy wins; any other difference is a CONFLICT.
#
# Deletions are reported, never repeated on the other side. Vault files in a folder the repo does
# not have are reported UNMAPPED (move them in the vault to a folder that mirrors the repo).
# Book pages are not synced: bin/sync-books.rb makes _books from the vault's Bookshelf notes.
# No git: review `git status _news _pages _posts _projects` and commit.
#
# Usage (Ruby standard library only):
#   bin/sync-vault.rb                           sync both ways
#   bin/sync-vault.rb --dry-run                 show what would happen; change nothing
#   bin/sync-vault.rb --prefer repo|vault       settle every conflict with that side's copy
#   bin/sync-vault.rb --prefer vault FILE...    only these files (as listed, e.g. _posts/en-gb/x.md)
# Exit status: 0 in sync, 1 conflicts left, 2 unmapped vault files.

require "digest"
require "fileutils"
require "json"

VAULT = ENV.fetch(
  "VAULT_DIR",
  File.expand_path("~/Library/Mobile Documents/iCloud~md~obsidian/Documents/ThePensive/2_Areas/website")
)
ROOT = File.expand_path("..", __dir__)
FOLDERS = %w[_news _pages _posts _projects].freeze
STATE = File.expand_path(IO.popen(["git", "-C", ROOT, "rev-parse", "--git-path", "vault-sync.json"], &:read).strip, ROOT)

def usage(status = 0)
  puts File.read(__FILE__)[/^# Usage.*?(?=^# Exit)/m].gsub(/^# ?/, "")
  exit status
end

dry_run = false
prefer = nil
only = []
args = ARGV.dup
until args.empty?
  case (arg = args.shift)
  when "--dry-run" then dry_run = true
  when "--prefer"
    prefer = args.shift
    usage(1) unless %w[repo vault].include?(prefer)
  when "-h", "--help" then usage
  when /\A-/ then warn("unknown option #{arg}") || usage(1)
  else only << arg
  end
end
abort "No vault folder at #{VAULT} (set VAULT_DIR)" unless Dir.exist?(VAULT)

# git's own id for a file's content, so it can be looked up in the repo's history
def blob_id(path)
  return nil unless File.file?(path)

  data = File.binread(path)
  Digest::SHA1.hexdigest("blob #{data.bytesize}\0#{data}")
end

def committed_versions(rel)
  IO.popen(["git", "-C", ROOT, "log", "--all", "--format=", "--raw", "--no-abbrev", "--", rel], &:read)
    .scan(/\b[0-9a-f]{40}\b/)
end

def markdown(base) = FOLDERS.flat_map { |f| Dir.glob("#{f}/**/*.md", base: base) }

state = File.exist?(STATE) ? JSON.parse(File.read(STATE)) : {}
report = Hash.new { |h, k| h[k] = [] }
unmapped = Hash.new(0)

copy = lambda do |rel, from, label|
  src, dst = from == :vault ? [File.join(VAULT, rel), File.join(ROOT, rel)] : [File.join(ROOT, rel), File.join(VAULT, rel)]
  unless dry_run
    FileUtils.mkdir_p(File.dirname(dst))
    FileUtils.cp(src, dst) # a fresh mtime, so Jekyll's watcher notices
  end
  report[label] << rel
  state[rel] = blob_id(src)
end

(markdown(VAULT) | markdown(ROOT)).sort.each do |rel|
  v = blob_id(File.join(VAULT, rel))
  r = blob_id(File.join(ROOT, rel))
  base = state[rel]

  if v == r
    state[rel] = v
  elsif v.nil? # only in the repo
    base ? report["DELETED in vault, kept in repo"] << rel : copy.(rel, :repo, "PULLED")
  elsif r.nil? # only in the vault
    if !Dir.exist?(File.join(ROOT, File.dirname(rel)))
      unmapped["#{File.dirname(rel)}/"] += 1
    elsif base
      report["DELETED in repo, kept in vault"] << rel
    else
      copy.(rel, :vault, "PUSHED")
    end
  elsif base == v then copy.(rel, :repo, "UPDATED->vault")   # only the repo changed
  elsif base == r then copy.(rel, :vault, "UPDATED->repo")   # only the vault changed
  elsif base.nil? && committed_versions(rel).include?(v)     # first run: the vault copy is an old version
    copy.(rel, :repo, "UPDATED->vault")
  elsif prefer && (only.empty? || only.include?(rel))
    copy.(rel, prefer.to_sym, prefer == "repo" ? "UPDATED->vault" : "UPDATED->repo")
  else
    report["CONFLICT"] << rel
  end
end

%w[PUSHED UPDATED->repo PULLED UPDATED->vault].each do |label|
  report[label].each { |rel| puts "#{dry_run ? 'DRY-RUN ' : ''}#{label} #{rel}" }
end
report.except("PUSHED", "UPDATED->repo", "PULLED", "UPDATED->vault", "CONFLICT").each do |label, rels|
  rels.each { |rel| puts "#{label}: #{rel}" }
end
unmapped.each { |dir, n| puts "UNMAPPED #{dir} (#{n} #{n == 1 ? 'file' : 'files'}): the repo has no such folder" }
puts "IGNORED _books/ in the vault: book pages come from the Bookshelf notes (bin/sync-books.rb)" if Dir.exist?(File.join(VAULT, "_books"))
report["CONFLICT"].each do |rel|
  warn "CONFLICT #{rel}: changed on both sides\n  diff '#{File.join(ROOT, rel)}' '#{File.join(VAULT, rel)}'"
end
warn "Settle conflicts with --prefer repo|vault [FILE...]" if report["CONFLICT"].any?

File.write(STATE, JSON.pretty_generate(state.sort.to_h)) unless dry_run
changed = %w[PUSHED UPDATED->repo PULLED UPDATED->vault].sum { |l| report[l].size }
puts "#{dry_run ? 'Would copy' : 'Copied'} #{changed} #{changed == 1 ? 'file' : 'files'}; " \
     "#{report['CONFLICT'].size} conflicts, #{unmapped.values.sum} unmapped."
puts "Review `git status #{FOLDERS.join(' ')}` and commit." if !dry_run && (report["PUSHED"] + report["UPDATED->repo"]).any?
exit 1 if report["CONFLICT"].any?
exit 2 if unmapped.any?
