---
layout: post
title: "An opinionated way of writing papers 5: Scripts to automate tasks and pack up your paper"
date: 2026-12-31
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: en-gb
giscus_comments: true
pretty_table: true
last_updated: 2026-12-31
---

Puedes leer la versión en mexicano de esta entrada [aquí](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/).

{% details Introduction and list of entries (skip it if you come from the previous entry) %}
Many mathematicians I know approach writing in LaTeX in a very naive and straightforward way, just as they would write their handwritten notes. Even though I have nothing against this approach, I believe that writing in LaTeX is an intrinsically different task.

If you have worked with me doing mathematics, notably writing things in LaTeX, you know that I am very opinionated about how the code should be written. Not only does this give me peace of mind, I truly believe that it improves our productivity quite a lot. Therefore, I have decided to write a blog entry with an opinionated guide to writing LaTeX papers, and here we are.

**Disclaimer**: if you are a coauthor of mine, or even a friend, and anything that I say feels personal, I apologise in advance. It is not my intention to criticise. I know that many of these things matter more to LaTeX nerds like myself, and I am trying to make your life easier by sharing some nice tools. That said, this blog entry is a set of opinions, which means, of course, that you don't need to agree with all of them. But I believe that if you follow my practices (or at least those that make sense to you), your life will improve.

In the end, this turned out to be longer than I expected, so I split it into several blog entries. The entries are here:

- [An opinionated way of writing papers 1: Friendly code and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/)
- [An opinionated way of writing papers 2: Draft/final mode and margin notes](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/)
- [An opinionated way of writing papers 3: Smart references](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/)
- [An opinionated way of writing papers 4: Version control and LaTeXDiff](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/)
- An opinionated way of writing papers 5: Scripts to automate tasks and pack up your paper (you are here already)

These are the opinions that you will find in them:

- [Opinion 0: Write friendly code](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/#opinion-0-write-friendly-code)
- [Opinion 1: Folders and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/#opinion-1-folders-and-file-structure)
- [Opinion 2: Work on your draft as if it were the final version](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/#opinion-2-work-on-your-draft-as-if-it-were-the-final-version)
- [Opinion 3: Use your margins smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/#opinion-3-use-your-margins-smartly)
- [Opinion 4: Use your references smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/#opinion-4-use-your-references-smartly)
- [Opinion 5: Use cleveref to reference things smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/#opinion-5-use-cleveref-to-reference-things-smartly)
- [Opinion 6: Use smart version control](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/#opinion-6-use-smart-version-control)
- [Opinion 7: Let a script do the boring part](#opinion-7-let-a-script-do-the-boring-part)
{% enddetails %}

Before anything else, if you are only here for the goods, I got you:

**The notes**. You can download a PDF with the opinions from the previous entries [here](https://anteromontonio.github.io/assets/latex/an-opinionated-way-of-writing-math-papers.pdf), in case you want to share it with your colleagues or students. That said, I would appreciate it if you sent them to my blog instead. The PDF does not include this entry, which is made to be read on a computer anyway.

**The paper template**. This is a template with all the opinions implemented. You can get it in one of several ways:

- From [this GitHub repository](https://github.com/anteromontonio/paper_template).
- From [this Overleaf project](https://www.overleaf.com/project/6b34f3ab15924736f080121b/share#4abcbd46fb8b8f9552958743e85e887af0628f15a4509bd8). It is read-only, so you need to copy it to your own account by following [these instructions](https://docs.overleaf.com/managing-projects-and-files/copying-a-project).
- As [a `zip` file](https://anteromontonio.github.io/assets/latex/paper_template.zip).

**The scripts to automate tasks**. You need to read the rest of this entry to know exactly what they do:

- [`pack.sh`](https://anteromontonio.github.io/assets/latex/pack.sh): packs everything into a `zip` file, ready to submit to a journal or arXiv.
- [`pack_poorman.sh`](https://anteromontonio.github.io/assets/latex/pack_poorman.sh): does the same, but first it runs the `poorman` option of `cleveref`, as discussed in [the third entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/).
- [`snapshot.sh`](https://anteromontonio.github.io/assets/latex/snapshot.sh): saves a snapshot of your paper and compares it with the last one using `latexdiff`, marking the differences in a PDF.
- [`submit.sh`](https://anteromontonio.github.io/assets/latex/submit.sh): my personal script, a bit of a mix of everything above but tailored to my needs.

Now, the actual juice: I will explain what these scripts do and how they do it, hoping that you can then adapt them to your own needs.

## Opinion 7: Let a script do the boring part

Everything that I have recommended in this series makes your life easier *while you write*: one file per section, notes in the margins, `cleveref`, `biblatex`... The problem is that the day you submit your paper, the journal wants precisely the opposite:

| What you have | What you have to send |
|---|---|
| One file per section | One single `.tex` file |
| `draft` mode, with notes, labels and line numbers | `final` mode |
| Images in `img` and references in `src` | Everything in the same folder |
| `cleveref` | Sometimes, plain text and `\ref` |
| `biblatex` | Sometimes, classic BibTeX |

You could do all this by hand, but it is tedious and very easy to do wrong. Even worse, you will have to do it again after the first referee report, and again after the second one. My opinion is that you should never do by hand something that a script can do for you.

There is only one rule, the same as in [the third entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/): **a script never touches your files**. It creates a copy, and it does all the dirty work there.

### How to use the scripts

A script is nothing but a text file with the commands that you would write in the terminal, one after the other. To use one of mine, download it and put it in the main folder of your project, next to `riemannHypothesis.tex`. Then open a terminal in that folder and run it:
```bash
bash pack.sh riemannHypothesis
```

All of them assume that you follow the file structure from [the first entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/): your images are in `img`, and your sections and your `.bib` file are in `src`.

### `pack.sh`: everything in one `zip` file

Let us go through the script step by step.

**The names**. The first line takes the name that you wrote after `pack.sh`. The other ones create a folder on your Desktop for the copy. Its name has the date and the time, so a new package does not replace an old one:
```bash
name="${1%.tex}"
out=~/Desktop/"${name}_$(date +%y-%m-%d_%H%M)"
mkdir -p "$out"
```

**One single file**. This is what `latexpand` does, as I explained in [the first entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/). It also removes all your embarrassing comments. The `|| exit 1` at the end means "if this fails, stop here":
```bash
latexpand "$name.tex" > "$out/$name.tex" || exit 1
```

**Final mode**. If you followed [the second entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/), you only need to change one word in the line of the `\documentclass`. The program `perl` finds and replaces text in a file, and it is most likely already on your computer:
```bash
perl -pi -e 's/\bdraft\b/final/ if /\\documentclass/' "$out/$name.tex"
```

**Everything in the same folder**. We copy the images, the references and, if you have them, the files with the class and the style of the journal. The first line tells the script to ignore the types of files that you don't have:
```bash
shopt -s nullglob
for file in img/*.{pdf,png,jpg,jpeg,eps} src/*.bib *.{cls,sty,bst}
do
    cp "$file" "$out"
done
```

**The paths**. This is the step that is easy to forget: we moved the files, but the code still looks for them in `img` and `src`. If you load your images with `graphicx`, you probably have a line with `\graphicspath`, as I recommended in [the first entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/). The first command changes that line, and the second one removes `img/` and `src/` from everything else:
```bash
perl -pi -e 's|\\graphicspath\{[^\\]*\}|\\graphicspath{ {./} }|' "$out/$name.tex"
perl -pi -e 's#\{(img|src)/#{#g' "$out/$name.tex"
```
This is the result, where `./` means "this same folder":

| In your paper | In the package |
|---|---|
| `\graphicspath{ {img/} }` | `\graphicspath{ {./} }` |
| `\includegraphics{img/zetaPlot}` | `\includegraphics{zetaPlot}` |
| `\addbibresource{src/riemannHypothesis.bib}` | `\addbibresource{riemannHypothesis.bib}` |

If you don't use `\graphicspath`, the first command does nothing. If you do, write it all in one line, because `perl` reads the file line by line.

**Pack it**. We go to the new folder and create the `zip` file:
```bash
cd "$out"
zip -q "$out.zip" * || exit 1
```

**Check it**. Finally, the script compiles the copy and tells you where everything is:
```text
Done. This is what you have to send: /Users/tero/Desktop/riemannHypothesis_27-01-01_1030.zip
And this is how it looks, check it first: /Users/tero/Desktop/riemannHypothesis_27-01-01_1030/riemannHypothesis.pdf
```
This PDF does not come from your project, but from the files that you are about to send. This means that if it looks right, the journal has everything it needs. **Always open it before you send anything**.

You have the complete code below, ready to copy into a file called `pack.sh`, or you can just download it [here](https://anteromontonio.github.io/assets/latex/pack.sh).

{% details The complete code of pack.sh %}
```bash
#!/bin/bash
# Pack a LaTeX paper in a zip file, ready for a journal or arXiv.
# Run it from the main folder of your paper:  bash pack.sh riemannHypothesis
# Public domain (CC0 1.0): use it, change it and share it as you like.

# The names
name="${1%.tex}"
if [[ ! -f "$name.tex" ]]; then
    echo "Go to the main folder of your paper and write the name of your main file. For example:"
    echo "  bash pack.sh riemannHypothesis"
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
```
{% enddetails %}

#### What you may want to change

- **The folders**: if yours have other names, replace `img` and `src` in the line that starts with `for` and in the last `perl` command.
- **The images**: if you use other types of files, add them to the list between the braces.
- **The bibliography**: the package has your `.bib` file, and [arXiv accepts it](https://info.arxiv.org/help/submit_tex.html). If a journal asks you for the `.bbl` file, you will find it in the folder on your Desktop, next to the PDF.

### `pack_poorman.sh`: the same, but without `cleveref`

Use this one only if the journal does not accept `cleveref`. In [the third entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/) I explained how to do it by hand: you add the option `poorman`, comment out `hyperref`, compile, undo all your changes and process your file. This script is `pack.sh` with that in the middle, right before creating the `zip` file. You use it in the same way:
```bash
bash pack_poorman.sh riemannHypothesis
```

**A temporary copy**. We need to compile a modified version of the paper, so we do it in a folder that nobody will ever see. That way, there is nothing to undo:
```bash
tmp="$(mktemp -d)"
cp "$out"/* "$tmp"
cd "$tmp"
```

**The option `poorman`**. Here is the trick: instead of editing the file, we give LaTeX some extra code *before* the file. The first line adds the option `poorman`, the second one prevents `hyperref` from being loaded, and the third one replaces its most common commands with harmless versions, so that LaTeX does not miss them. Then we compile twice, so that all the labels are in place:
```bash
before='\PassOptionsToPackage{poorman}{cleveref}'
before+='\makeatletter\disable@package@load{hyperref}{}\makeatother'
before+='\providecommand\hypersetup[1]{}\providecommand\href[2]{#2}\providecommand\texorpdfstring[2]{#1}'
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null
```

**Goodbye, `cleveref`**. Now we have the file `riemannHypothesis.sed`, and we use it exactly as in the third entry:
```bash
sed -f "$name.sed" "$name.tex" | grep -v crefalias > "$out/$name.tex"
```

**The labels that do not exist**. If you have a `\cref` to a label that does not exist, `poorman` simply deletes it, so you would send "by , we have" to the journal. The script looks for these labels and shows them to you:
```bash
if grep "Warning: Reference" "$name.log"; then
    echo "The labels above do not exist, so those references are now empty. Fix them and try again"
fi
```

You have the complete code below, ready to copy into a file called `pack_poorman.sh`, or you can just download it [here](https://anteromontonio.github.io/assets/latex/pack_poorman.sh).

{% details The complete code of pack_poorman.sh %}
```bash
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
```
{% enddetails %}

### `snapshot.sh`: compare with your last version

This one does the four steps of level 3 in [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/), and you don't even need to write the name of your file:
```bash
bash snapshot.sh
```

The result is in the folder `diff`:
```text
Snapshot of today: diff/27-01-01_riemannHypothesis.tex
Marking what changed since diff/26-12-30_riemannHypothesis.tex...
PDF with the changes: diff/27-01-01_riemannHypothesis_diff.pdf
```

The commands `latexpand`, `latexdiff` and `latexmk` are the same as in the fourth entry. The only new thing is that the script finds the old snapshot by itself:
```bash
for f in diff/[0-9][0-9]-[0-9][0-9]-[0-9][0-9]_"$name".tex
do
    [[ "$f" == "$new.tex" ]] || old="$f"
done
```
It goes through all your snapshots in alphabetical order, skips the one from today and keeps the last one. This is why I write the dates as `YY-MM-DD`: the alphabetical order is also the chronological order.

The first time there is nothing to compare with, so you only get the snapshot. To compare with an older one, write its name:
```bash
bash snapshot.sh diff/26-12-30_riemannHypothesis.tex
```

You have the complete code below, ready to copy into a file called `snapshot.sh`, or you can just download it [here](https://anteromontonio.github.io/assets/latex/snapshot.sh).

{% details The complete code of snapshot.sh %}
```bash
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
```
{% enddetails %}

#### If you use git, you don't need this one

With git, every commit is already a snapshot, with its date, its author and a message that says what you did. The script would only give you a second copy of something that you already have, and only for the days when you remembered to run it. Use `git ld` instead (level 4 of [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/)): it compares any two commits, and you don't need to keep any extra files.

You don't need it in Overleaf either, because there the file `latexmkrc` from level 2 does the same job.

The scripts that pack your paper are a different story. Git keeps your versions, but it doesn't prepare them for a journal, so those are useful for everybody.

### `submit.sh`: the one that I use

This is `pack.sh` and `pack_poorman.sh` in one single script, with some extra things that I need. It doesn't create snapshots because, as you know by now, I use git. It finds the main file and the folders by itself, so I only have to choose where the paper is going:

- To a journal (without `cleveref`):

  ```bash
  bash submit.sh
  ```

- To a journal that does not accept `biblatex` either:

  ```bash
  bash submit.sh --bibtex
  ```

- To arXiv (with `cleveref`, and without line numbers):

  ```bash
  bash submit.sh --arxiv
  ```

The option `--bibtex` removes `biblatex` from the preamble and replaces `\printbibliography` with the classic `\bibliographystyle` and `\bibliography`. Your `.bib` file stays the same, and this is precisely why I insist so much on having your references in that format. It only works if you cite with `\cite`, because commands such as `\textcite` do not exist in BibTeX.

It also checks more things than the others. For example, it warns you if there are still notes in your code.

You are welcome to use it, but it is much longer than the others. If you want a script to adapt to your needs, start with `pack.sh`.

{% details All the options of submit.sh %}

| Option | Effect |
|---|---|
| `-a`, `--arxiv` | Packs the paper for arXiv |
| `-b`, `--bibtex` | Replaces `biblatex` with BibTeX |
| `--style NAME` | The style of the bibliography for `--bibtex`. If you don't choose one, it is `amsplain` |
| `-c`, `--cleveref` | Keeps `cleveref` |
| `-l`, `--no-linenumbers` | Removes the line numbers |
| `-o`, `--output FOLDER` | Saves the result in another folder, not on the Desktop |
| `-n`, `--no-zip` | Creates a folder instead of a `zip` file |
| `-k`, `--keepdir` | Creates both |
| `--no-check` | Does not compile the result. It is faster, but you don't get the PDF |
| `-s`, `-i`, `-e` | The folder with the references, the folder with the images and the types of images, if yours are different |

If there are several main files in the same folder, write the name of the one you want: `bash submit.sh riemannHypothesis.tex`.
{% enddetails %}

You have the complete code below, ready to copy into a file called `submit.sh`, or you can just download it [here](https://anteromontonio.github.io/assets/latex/submit.sh).

{% details The complete code of submit.sh %}
```bash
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
```
{% enddetails %}

### Before you send anything

- **Delete your notes**. The notes that you write with `todonotes` are hidden in `final` mode, but they are still in the code. If you don't want the editor to read what you think of Lemma 4.1, delete them. Remember that anyone can download the code of your paper from arXiv. To be honest, my coauthors and I just comment out our notes (so that they are still there, just in case), and `latexpand` removes them. Keep this in mind.
- **Check the template of the journal**. The scripts don't change your document class. If the journal asks you to use its own, change it in your main file before you run them.

### Notes about the scripts

{% details Use them in all your papers %}
If you don't want to have a copy of the scripts in every project, put them in a folder where your computer looks for programs. On macOS and Linux, go to the folder where you downloaded them and run this, with the ones that you want:
```bash
sudo mkdir -p /usr/local/bin
sudo cp pack.sh /usr/local/bin/pack
sudo cp snapshot.sh /usr/local/bin/snapshot
sudo chmod 755 /usr/local/bin/pack /usr/local/bin/snapshot
```
Now you can write `pack riemannHypothesis` or `snapshot` in any of your projects.
{% enddetails %}

- You need `latexpand` and `latexmk`, and also `latexdiff` for the snapshots. They are part of the full TeX Live and MacTeX installations. See [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/) if you don't have them.
- The scripts work on macOS and Linux. I haven't tried them on Windows, but the place to run them would be Git Bash, which comes with git. It doesn't have the program `zip`, so you would have to compress the folder yourself.
- If you work in Overleaf, download your project as a `zip` file and run the scripts on your computer.
- The scripts and the template are in the public domain, so do whatever you want with them.

This is the end of the fifth entry, and also of this series. If you made it this far, thank you! You don't have to follow all my opinions, but I hope that at least one of them makes your next paper a bit less painful. And if you ever write a paper with me, now you know what to expect.
