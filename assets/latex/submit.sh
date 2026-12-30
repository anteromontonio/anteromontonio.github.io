#!/bin/bash
# Pack a LaTeX paper into a single .zip, ready for a journal or for arXiv.
# Run it from the main folder of the paper. Your files are only read, never changed.
# Public domain (CC0 1.0): use it, change it and share it as you like.

main=""      # empty: found automatically
src=""
img=""
imgE="pdf,png,jpg,jpeg,eps"
out=""
arxiv=false
bibtex=false
bst="amsplain"
poor=true
lineNumbers=true
check=true
zipIt=true
keepDir=false

usage() {
    cat <<'EOF'
Usage: submit [paper.tex] [options]

Run it from the main folder of your paper. Without options, it packs the paper
for a journal: one .tex file without cleveref, the images and the bibliography.

Options:
  -a, --arxiv           pack for arXiv: keep cleveref and remove the line numbers
  -b, --bibtex          replace biblatex by BibTeX, for journals that don't accept it
      --style NAME      style of the bibliography for -b (default: amsplain)
  -c, --cleveref        keep cleveref
  -l, --no-linenumbers  remove the line numbers
  -o, --output FOLDER   where to save the result (default: the Desktop)
  -n, --no-zip          create a folder instead of a .zip
  -k, --keepdir         create both, the folder and the .zip
      --no-check        do not compile the result to check it
  -h, --help            show this help

Only if your folders have other names:
  -s, --source FOLDER   folder with the .bib files (default: src or source)
  -i, --img FOLDER      folder with the images (default: img, or the one above)
  -e, --img_ext LIST    types of images (default: pdf,png,jpg,jpeg,eps)
EOF
}

die() {
    echo "Error: $*" >&2
    exit 1
}

warn() {
    echo "Warning: $*" >&2
}

# run a LaTeX command silently inside $1, with limits on time and file size
runtex() {
    local dir="$1"
    shift
    (
        cd "$dir" || exit 1
        ulimit -f 400000
        export max_print_line=10000 # do not break the lines of the .log
        perl -e 'alarm shift; exec @ARGV or exit 127' 600 "$@" </dev/null >/dev/null 2>&1
    )
}

#parse options
while [[ $# -gt 0 ]]
do
    case "$1" in
        -h|--help)            usage; exit 0 ;;
        -a|--arxiv)           arxiv=true; shift ;;
        -b|--bibtex)          bibtex=true; shift ;;
        -c|--cleveref)        poor=false; shift ;;
        -p|--poorman)         poor=false; shift ;; # old name of -c
        -l|--no-linenumbers)  lineNumbers=false; shift ;;
        -n|--no-zip)          zipIt=false; shift ;;
        -z|--zip)             zipIt=true; shift ;; # already the default
        -k|--keepdir)         keepDir=true; shift ;;
        --no-check)           check=false; shift ;;
        -m|--main|-i|--img|-s|--source|-e|--img_ext|-o|--output|--style)
            [[ $# -ge 2 ]] || die "option $1 needs a value"
            case "$1" in
                -m|--main)    main="$2" ;;
                -i|--img)     img="$2" ;;
                -s|--source)  src="$2" ;;
                -e|--img_ext) imgE="$2" ;;
                -o|--output)  out="$2" ;;
                --style)      bst="$2"; bibtex=true ;;
            esac
            shift 2
            ;;
        -*)
            die "unknown option: $1. Run submit -h to see the options"
            ;;
        *)
            [[ -z "$main" ]] || die "only one main file, please: $main or $1?"
            main="$1"
            shift
            ;;
    esac
done

# for arXiv, cleveref is fine and nobody needs the line numbers
if $arxiv; then
    poor=false
    lineNumbers=false
fi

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
        *) die "there are several main files here (${candidates[*]}). Choose one, for example: submit ${candidates[0]}" ;;
    esac
fi
[[ -f "$main" || ! -f "$main.tex" ]] || main="$main.tex" # the .tex is optional
[[ -f "$main" ]] || die "main file not found: $main"

# the folders: the first one that exists
firstdir() {
    local d
    for d in "$@"
    do
        [[ -d "$d" ]] && echo "$d" && return
    done
}
[[ -n "$src" ]] || src="$(firstdir src source .)"
[[ -n "$img" ]] || img="$(firstdir img "$src")"
[[ -n "$out" ]] || out="$(firstdir "$HOME/Desktop" .)"

# normalise ./dir/ to dir
img="${img#./}"; img="${img%/}"
src="${src#./}"; src="${src%/}"

# split the extensions on commas or spaces
IFS=', ' read -r -a exts <<< "$imgE"
[[ ${#exts[@]} -gt 0 ]] || die "no image extensions given"

#check everything before creating any file
[[ -d "$img" ]] || die "image folder not found: $img"
[[ -d "$src" ]] || die "source folder not found: $src"
[[ -d "$out" ]] || die "output folder not found: $out"
out="$(cd "$out" && pwd)"
command -v perl >/dev/null || die "perl not found"
command -v latexpand >/dev/null || die "latexpand not found. Install it with: tlmgr install latexpand"
if $poor; then
    command -v pdflatex >/dev/null || die "pdflatex not found"
fi
if $check; then
    command -v latexmk >/dev/null || die "latexmk not found. Install it, or use --no-check"
fi
if $zipIt && ! command -v zip >/dev/null; then
    warn "zip not found, so the result will be a folder"
    zipIt=false
fi

mainName="$(basename "$main")"
name="${mainName%.*}"

where="a journal"
$arxiv && where="arXiv"
echo "Packing $main for $where (images in $img, bibliography in $src)"

# temporary directory for the compilations
build="$(mktemp -d)" || die "could not create a temporary directory"
trap 'rm -rf "$build"' EXIT

dest="$out/${name}_$(date "+%Y-%m-%d_%H%M")"
# a second run in the same minute gets -2, -3, ...
base="$dest"
n=2
while [[ -e "$dest" || -e "$dest.zip" || -e "$dest.pdf" ]]
do
    dest="$base-$n"
    n=$((n + 1))
done
target="$dest/$mainName"
mkdir "$dest" || die "could not create $dest"

#merge all the \input files, without the comments
latexpand "$main" -o "$target" || die "latexpand failed"
echo "- All the .tex files are now one, without comments"

#force the final option (and drop draft) in \documentclass, so that packages
#loaded with obeyFinal, such as todonotes, hide their output
perl -0777 -pi -e '
    $n = s{\\documentclass\s*(?:\[(.*?)\])?(?=\s*\{)}{
        my $o = defined $1 ? $1 : "";
        1 while $o =~ s/(^|,)[\s%]*(?:draft|final)[\s%]*(?:,|$)/$1/;
        $o =~ s/,\s*$//;
        "\\documentclass[final" . ($o =~ /\S/ ? ",$o" : "") . "]"
    }se;
    warn "Warning: no \\documentclass found, final not set\n" unless $n;
' "$target" || die "could not set the final option"
echo "- The paper is in final mode"

#remove the commands that turn on the line numbers; the lineno package is kept
if ! $lineNumbers; then
    perl -0777 -pi -e '
        s/\\(?:pagewise|running)?linenumbers(?![A-Za-z])\*?(?:\[\d*\])?//g;
        s/\\(?:begin|end)\{(?:pagewise|running)?linenumbers\*?\}(?:\[\d*\])?//g;
    ' "$target" || die "could not remove the line numbers"
    echo "- Line numbers removed"
fi

#copy the images
count=0
for ext in "${exts[@]}"
do
    ext="${ext#.}" # accept .pdf as well as pdf
    for f in "$img"/*."$ext"
    do
        # the PDF of the paper itself is not an image
        [[ "$(basename "$f")" == "$name.pdf" ]] && continue
        cp "$f" "$dest/" || die "could not copy $f"
        count=$((count + 1))
    done
done
echo "- Images copied: $count"

#all the images are now next to the main file
perl -0777 -pi -e 's|(\\graphicspath\s*\{)(?:\s*\{[^{}]*\})+\s*\}|$1\{./\}\}|g' "$target" \
    || die "could not update \\graphicspath"

#remove the image directory from \includegraphics{img/fig}
IMG="$img" perl -pi -e 's|(\\includegraphics\*?\s*(?:\[[^\]]*\])?\s*\{)(?:\./)?\Q$ENV{IMG}\E/|$1|g' "$target" \
    || die "could not update \\includegraphics"

#copy bib files and change their paths
bibs=("$src"/*.bib)
if [[ "$src" == "." ]]; then
    # biblatex creates paper-blx.bib by itself
    bibs=()
    for f in *.bib
    do
        [[ "$f" == *-blx.bib ]] || bibs+=("$f")
    done
fi
[[ ${#bibs[@]} -gt 0 ]] || warn "no .bib files in $src"
for f in "${bibs[@]}"
do
    cp "$f" "$dest/" || die "could not copy $f"
    # the .bib extension is optional, as in \bibliography{src/refs}
    BIB="${f%.bib}" STEM="$(basename "$f" .bib)" perl -pi -e \
        's|(?<![\w/.-])(?:\./)?\Q$ENV{BIB}\E(?=\.bib\b\|\s*[,}])|$ENV{STEM}|g' "$target" \
        || die "could not update the path of $f"
done

#copy local classes and styles, if any
for f in *.cls *.sty *.bst *.bbx *.cbx
do
    cp "$f" "$dest/" || die "could not copy $f"
    echo "- Copied $f"
done

#write the options of cleveref in one line, without poorman: it is only needed
#below, on a temporary copy
perl -0777 -pi -e '
    s{(\\usepackage\s*\[)([^\]]*)(\]\s*\{cleveref\})}{
        my ($a, $o, $b) = ($1, $2, $3);
        $o =~ s/\s+//g;
        $o =~ s/(^|,)poorman(?:,|$)/$1/;
        "$a$o$b"
    }ge;
' "$target" || die "could not update the options of cleveref"

#replace biblatex by BibTeX
if $bibtex; then
    if ! grep -q '{biblatex}' "$target"; then
        warn "the paper does not load biblatex, so -b changes nothing"
        bibtex=false
    else
        left="$(grep -nE '\\([tT]ext|[fF]oot|[sS]mart|[sS]uper|[fF]ull|foot[fF]ull)cite|\\[cC]ites|\\(auto|paren|text)cites|\\[cC]ite(author|title|year|date|url)|\\cite\*?\[[^]]*\]\[' "$target")"
        if [[ -n "$left" ]]; then
            cut -c1-150 <<< "$left" | head -n 5 >&2
            rm -rf "$dest"
            die "BibTeX does not have the citation commands in the lines above. Use \\cite there and try again"
        fi
        BST="$bst" perl -0777 -pi -e '
            my @bibs;
            s/\\addbibresource\s*(?:\[[^\]]*\])?\s*\{\s*([^{}]*?)(?:\.bib)?\s*\}[ \t]*\n?/push @bibs, $1; ""/ge;
            s/\\usepackage\s*(?:\[[^\]]*\])?\s*\{biblatex\}[ \t]*\n?//g;
            s/\\ExecuteBibliographyOptions\s*(?:\[[^\]]*\])?\s*(\{(?:[^{}]|(?1))*\})[ \t]*\n?//g;
            s/\\(?:[aA]uto|[pP]aren)cite\b\*?/\\cite/g;
            my $new = "\\bibliographystyle{$ENV{BST}}\n\\bibliography{" . join(",", @bibs) . "}";
            my $n = 0;
            s/\\printbibliography\s*(?:\[(?:[^\[\]{}]|(\{(?:[^{}]|(?1))*\}))*\])?/$n++ ? "" : $new/ge;
        ' "$target" || die "could not replace biblatex"
        echo "- biblatex replaced by BibTeX, with the style $bst"
    fi
fi

#poorman: replace \cref by plain text and \ref
if $poor && grep -qE '\\(usepackage|RequirePackage).*\{cleveref\}' "$target"; then
    mkdir "$build/poor" && cp -R "$dest/." "$build/poor/" || die "could not copy to $build"
    # poorman does not write the \cref rules if hyperref is loaded, so disable it.
    # Errors are expected here if the paper uses other hyperref commands.
    pre='\PassOptionsToPackage{poorman}{cleveref}'
    pre+='\makeatletter\disable@package@load{hyperref}{}\makeatother'
    pre+='\providecommand\hypersetup[1]{}\providecommand\texorpdfstring[2]{#1}\providecommand\href[2]{#2}'
    for i in 1 2
    do
        runtex "$build/poor" pdflatex -interaction=nonstopmode -jobname="$name" "$pre\\input{$mainName}"
    done
    [[ -s "$build/poor/$name.sed" ]] || die "could not replace cleveref. Use -c to keep it"
    sed -f "$build/poor/$name.sed" "$target" > "$build/poor.tex" || die "could not replace cleveref. Use -c to keep it"
    # poorman does not know \crefalias, with or without its \AddToHook
    perl -0777 -pi -e '
        s/^[ \t]*\\AddToHook\{[^{}]*\}\{\s*\\crefalias\{[^{}]*\}\{[^{}]*\}\s*\}[ \t]*\n//mg;
        s/\\crefalias\{[^{}]*\}\{[^{}]*\}//g;
    ' "$build/poor.tex" || die "could not remove \\crefalias"
    left="$(grep -nE '\\(([lL]abel|[nN]ame|lc[nN]ame)?[cC]ref|[cC]pageref)[a-zA-Z]*' "$build/poor.tex")"
    if [[ -n "$left" ]]; then
        cut -c1-150 <<< "$left" | head -n 5 >&2
        rm -rf "$dest"
        die "the cleveref commands in the lines above could not be replaced. Use -c to keep cleveref"
    fi
    cp "$build/poor.tex" "$target" || die "could not replace $target"
    echo "- cleveref replaced by plain text"
    # poorman deletes the references to labels that do not exist
    lost="$(sed -n "s/^LaTeX Warning: Reference \`\([^']*\)'.*undefined.*/\1/p" "$build/poor/$name.log" | sort -u)"
    if [[ -n "$lost" ]]; then
        warn "these labels do not exist, so the references to them are empty in the result:"
        sed 's/^/    /' <<< "$lost" >&2
    fi
fi

#compile a copy of the result: this checks it, and creates the .bbl
if $check; then
    echo "- Compiling the result to check it..."
    mkdir "$build/check" && cp -R "$dest/." "$build/check/" || die "could not copy to $build"
    log="$build/check/$name.log"
    if ! runtex "$build/check" latexmk -norc -pdf -interaction=nonstopmode "$mainName"; then
        grep -A 2 '^!' "$log" 2>/dev/null | head -n 12 >&2
        die "the packed paper does not compile, see the lines above. If your paper compiles in final mode, look at $dest"
    fi
    grep -E '^(LaTeX|Package (biblatex|natbib)) Warning: .*(undefined|empty bibliography)' "$log" | sort -u | head -n 10 >&2
    $bibtex && grep -E '^Warning--empty (journal|year|publisher)' "$build/check/$name.blg" | head -n 10 >&2
    cp "$build/check/$name.pdf" "$dest.pdf" || die "could not copy the PDF"

    #the .bbl is the bibliography, already processed
    if [[ -s "$build/check/$name.bbl" ]]; then
        # arXiv uses TeX Live 2025, which only reads version 3.3 (biblatex only)
        version="$(sed -n 's/.*biblatex bbl format version \([0-9.]*\).*/\1/p' "$build/check/$name.bbl" | head -n 1)"
        if $arxiv && [[ -n "$version" && "$version" != "3.3" ]]; then
            echo "- Bibliography: .bib (arXiv would not read your .bbl: it has format $version, not 3.3)"
        else
            cp "$build/check/$name.bbl" "$dest/" || die "could not copy $name.bbl"
            if $arxiv; then
                for f in "${bibs[@]}"
                do
                    rm "$dest/$(basename "$f")"
                done
                echo "- Bibliography: .bbl"
            else
                echo "- Bibliography: .bib and .bbl"
            fi
        fi
    fi
fi
eps=("$dest"/*.eps)
if $arxiv && [[ ${#eps[@]} -gt 0 ]]; then
    warn "arXiv may not accept .eps images, convert them to .pdf"
fi

#final mode hides the notes in the PDF, but not in the code
notes="$(perl -0777 -ne '
    my ($pre, $body) = split /\\begin\{document\}/, $_, 2;
    my %n = map { $_ => 1 } qw(todo missingfigure);
    # commands defined with \todo, such as \authornote, and those defined with them
    for (1 .. 3) {
        while ($pre =~ /\\(?:(?:re)?newcommand|NewDocumentCommand)\*?\s*\{?\\([A-Za-z]+)\}?(?:\[[^\]]*\])*\s*((?:\{(?:[^{}]|(\{(?:[^{}]|(?3))*\}))*\}\s*)+)/g) {
            my ($c, $d) = ($1, $2);
            $n{$c} = 1 if grep { $d =~ /\\$_(?![A-Za-z])/ } keys %n;
        }
    }
    my $re = join "|", sort keys %n;
    for (split /\n/, $body // "") { print substr($_, 0, 100), "\n" if /\\(?:$re)(?![A-Za-z])/ }
' "$target")"
if [[ -n "$notes" ]]; then
    warn "$(wc -l <<< "$notes" | tr -d ' ') line(s) with notes. They are not in the PDF, but anyone who opens the .tex can read them:"
    head -n 5 <<< "$notes" | sed 's/^/    /' >&2
fi

#zip the folder, and delete it unless -k is given
result="$dest"
if $zipIt; then
    folder="$(basename "$dest")"
    if $arxiv; then
        # arXiv compiles from the top level of the .zip
        (cd "$dest" && zip -qr "../$folder.zip" .) || die "could not create the zip"
    else
        (cd "$out" && zip -qr "$folder.zip" "$folder") || die "could not create the zip"
    fi
    $keepDir || rm -rf "$dest"
    result="$dest.zip"
fi

echo
echo "Done. This is what you have to send: $result"
if $check; then
    echo "And this is how it looks, check it first: $dest.pdf"
fi
