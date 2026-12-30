#!/bin/bash
# Save a snapshot of a LaTeX paper in the folder diff, and mark what changed since an older one.
# Run it from the main folder of the paper. If you use git, you don't need it.
# Public domain (CC0 1.0): use it, change it and share it as you like.

usage() {
    cat <<'EOF'
Usage: snapshot [older snapshot] [options]

Run it from the main folder of your paper. It saves the current version in a
single file, diff/YY-MM-DD_paper.tex, and compares it with the most recent
snapshot from another day. The changes are in diff/YY-MM-DD_paper_diff.pdf.

To compare with another snapshot, write its name:
  snapshot diff/26-12-30_paper.tex

Options:
  -m, --main FILE   main .tex file, if there are several in the folder
  -h, --help        show this help
EOF
}

die() {
    echo "Error: $*" >&2
    exit 1
}

main=""
old=""
while [[ $# -gt 0 ]]
do
    case "$1" in
        -h|--help) usage; exit 0 ;;
        -m|--main) [[ $# -ge 2 ]] || die "option $1 needs a value"; main="$2"; shift 2 ;;
        -*)        die "unknown option: $1. Run it with -h to see the options" ;;
        *)         [[ -z "$old" ]] || die "only one older snapshot, please"; old="$1"; shift ;;
    esac
done

for program in latexpand latexdiff latexmk
do
    command -v $program >/dev/null || die "$program not found. Install it with: tlmgr install $program"
done
shopt -s nullglob

# the main file: the only .tex file here with a \documentclass
if [[ -z "$main" ]]; then
    candidates=()
    for f in *.tex
    do
        grep -qE '^[^%]*\\documentclass' "$f" && candidates+=("$f")
    done
    case ${#candidates[@]} in
        0) die "there is no main .tex file here. Go to the main folder of your paper and try again" ;;
        1) main="${candidates[0]}" ;;
        *) die "there are several main files here (${candidates[*]}). Choose one with -m, for example: -m ${candidates[0]}" ;;
    esac
fi
[[ -f "$main" ]] || die "main file not found: $main"
name="$(basename "$main" .tex)"
new="diff/$(date +%y-%m-%d)_$name"

# the older snapshot: they are sorted by date, so the last one is the most recent
if [[ -z "$old" ]]; then
    for f in diff/[0-9][0-9]-[0-9][0-9]-[0-9][0-9]_"$name".tex
    do
        [[ "$f" == "$new.tex" ]] || old="$f"
    done
fi
[[ -z "$old" || -f "$old" ]] || die "snapshot not found: $old"
[[ "$old" != "$new.tex" ]] || die "$old is the snapshot of today. Choose one from another day"

mkdir -p diff
latexpand --keep-comments "$main" > "$new.tex" || die "latexpand failed"
echo "Snapshot of today: $new.tex"
if [[ -z "$old" ]]; then
    echo "There is no older snapshot to compare with yet. Come back when you have changed something."
    exit 0
fi

# if the marked version does not compile, mark the equations in a simpler way
echo "Marking what changed since $old..."
for markup in coarse whole off
do
    latexdiff --math-markup=$markup "$old" "$new.tex" > "${new}_diff.tex" 2>/dev/null || die "latexdiff failed"
    if latexmk -norc -pdf -interaction=nonstopmode -auxdir=diff/tmp -outdir=diff "${new}_diff.tex" </dev/null >/dev/null 2>&1; then
        rm -r diff/tmp "${new}_diff.tex"
        echo "PDF with the changes: ${new}_diff.pdf"
        [[ $markup == coarse ]] || echo "(the equations are marked with --math-markup=$markup, because the usual way did not compile)"
        exit 0
    fi
    rm -rf diff/tmp "${new}_diff.pdf" # incomplete
done
die "the version with the changes does not compile. Check that your paper compiles, and look at ${new}_diff.tex"
