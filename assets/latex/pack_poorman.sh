#!/bin/bash
# Pack a LaTeX paper in a zip file, with plain text and \ref instead of cleveref.
# Run it from the main folder of your paper:  bash pack_poorman.sh riemannHypothesis
# Public domain (CC0 1.0): use it, change it and share it as you like.

# The names
name="${1%.tex}"
if [[ ! -f "$name.tex" ]]; then
    echo "Go to the main folder of your paper and write the name of your main file. For example:"
    echo "  bash pack_poorman.sh riemannHypothesis"
    exit 1
fi
out=~/Desktop/"${name}_$(date +%y-%m-%d_%H%M)"
mkdir -p "$out"

# One single file
latexpand "$name.tex" > "$out/$name.tex" || exit 1

# Final mode
perl -pi -e 's/\bdraft\b/final/ if /\\documentclass/' "$out/$name.tex"

# Everything in the same folder
shopt -s nullglob
for file in img/*.{pdf,png,jpg,jpeg,eps} src/*.bib *.{cls,sty,bst}
do
    cp "$file" "$out"
done

# The paths
perl -pi -e 's|\\graphicspath\{[^\\]*\}|\\graphicspath{ {./} }|' "$out/$name.tex"
perl -pi -e 's#\{(img|src)/#{#g' "$out/$name.tex"

# Replace cleveref, working on a temporary copy
tmp="$(mktemp -d)"
cp "$out"/* "$tmp"
cd "$tmp"

before='\PassOptionsToPackage{poorman}{cleveref}'
before+='\makeatletter\disable@package@load{hyperref}{}\makeatother'
before+='\providecommand\hypersetup[1]{}\providecommand\href[2]{#2}\providecommand\texorpdfstring[2]{#1}'
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null

if [[ ! -s "$name.sed" ]]; then
    echo "cleveref did not create its script. Does your paper load cleveref? If not, use pack.sh"
    exit 1
fi
sed -f "$name.sed" "$name.tex" | grep -v crefalias > "$out/$name.tex"

if grep "Warning: Reference" "$name.log"; then
    echo "The labels above do not exist, so those references are now empty. Fix them and try again"
fi

# Pack it
cd "$out"
zip -q "$out.zip" * || exit 1

# Check it
if latexmk -pdf -interaction=nonstopmode "$name.tex" > /dev/null 2>&1; then
    echo "Done. This is what you have to send: $out.zip"
    echo "And this is how it looks, check it first: $out/$name.pdf"
else
    echo "The packed paper does not compile. Look for the error in $out/$name.log"
    exit 1
fi
