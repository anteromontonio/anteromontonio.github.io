---
layout: post
title: "An opinionated way of writing papers 4: Version control and LaTeXDiff"
date: 2026-12-30
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: en-gb
giscus_comments: true
pretty_table: true
last_updated: 2026-12-30
---

Puedes leer la versión en mexicano de esta entrada [aquí](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/).

{% details Introduction and list of entries (skip it if you come from the previous entry) %}
Many mathematicians I know approach writing in LaTeX in a very naive and straightforward way, just as they would write their handwritten notes. Even though I have nothing against this approach, I believe that writing in LaTeX is an intrinsically different task.

If you have worked with me doing mathematics, notably writing things in LaTeX, you know that I am very opinionated about how the code should be written. Not only does this give me peace of mind, I truly believe that it improves our productivity quite a lot. Therefore, I have decided to write a blog entry with an opinionated guide to writing LaTeX papers, and here we are.

**Disclaimer**: if you are a coauthor of mine, or even a friend, and anything that I say feels personal, I apologise in advance. It is not my intention to criticise. I know that many of these things matter more to LaTeX nerds like myself, and I am trying to make your life easier by sharing some nice tools. That said, this blog entry is a set of opinions, which means, of course, that you don't need to agree with all of them. But I believe that if you follow my practices (or at least those that make sense to you), your life will improve.

In the end, this turned out to be longer than I expected, so I split it into several blog entries. The entries are here:

- [An opinionated way of writing papers 1: Friendly code and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/)
- [An opinionated way of writing papers 2: Draft/final mode and margin notes](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/)
- [An opinionated way of writing papers 3: Smart references](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/)
- [An opinionated way of writing papers 4: Version control and LaTeXDiff](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/) (you are here already)
- [An opinionated way of writing papers 5: Scripts to automate tasks and pack up your paper](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/)

These are the opinions that you will find in them:

- [Opinion 0: Write friendly code](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/#opinion-0-write-friendly-code)
- [Opinion 1: Folders and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/#opinion-1-folders-and-file-structure)
- [Opinion 2: Work on your draft as if it were the final version](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/#opinion-2-work-on-your-draft-as-if-it-were-the-final-version)
- [Opinion 3: Use your margins smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/#opinion-3-use-your-margins-smartly)
- [Opinion 4: Use your references smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/#opinion-4-use-your-references-smartly)
- [Opinion 5: Use cleveref to reference things smartly](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/#opinion-5-use-cleveref-to-reference-things-smartly)
- [Opinion 6: Use smart version control](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/#opinion-6-use-smart-version-control)
- [Opinion 7: Let a script do the boring part](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/#opinion-7-let-a-script-do-the-boring-part)
{% enddetails %}

In this fourth entry, I will cover version control and LaTeXDiff.

## Opinion 6: Use smart version control

In a [previous entry](https://anteromontonio.github.io/blog/2026/git-for-mathematicians/) (not in this series) I covered the basics of using git to write LaTeX papers. In my opinion, git is the best way of keeping track of your versions, but this entry is not necessarily about that: if you are not comfortable using git, do not worry, I still have something for you here.

This entry is about [LaTeXDiff](https://www.ctan.org/pkg/latexdiff), a tool that compares two versions of a LaTeX document and marks the changes. It is very useful, and I believe that it is underused by mathematicians. I will show you four ways of using it. Each level is slightly more complex than the previous one, but it also offers more flexibility. My goal is that there is one for each level of comfort with the tools, so **you only need to read the next section and the level that suits you**:

| Level | What you need | Where your old versions live |
|---|---|---|
| [1: Online](#level-1-latexdiff-online) | A browser | `zip` files in the folder `diff` |
| [2: Overleaf](#level-2-latexdiff-in-overleaf) | A project in Overleaf | Snapshots in the folder `diff` |
| [3: Your computer](#level-3-latexdiff-on-your-computer) | LaTeX and a terminal | Snapshots in the folder `diff` |
| [4: Git](#level-4-latexdiff-with-git) | The same as in level 3, and git | Your commits |

### What all the levels have in common

**The project**. I will assume, as in previous entries, that your project follows the file structure that I recommend in [the first entry in this series](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/): the main file is `riemannHypothesis.tex`, your sections are in `src` and there is a folder called `diff`. The main file loads the sections with their path from the top level, for example `\input{src/intro.tex}`. If you do not follow that structure, you will have to adapt the instructions to your own.

**The dates**. Let us say that today is 1 January 2027, that your New Year's resolution is to finally finish that paper, and that you want to see what has changed since 30 December 2026 (if the answer is "nothing", don't worry: you were on holiday). I write the dates in the names of the files as `YY-MM-DD`, so `26-12-30` is always the old version and `27-01-01` is always the current one. Of course, replace them with your own dates.

**The result**. At the end, your `diff` folder will look like this:
```text
diff/
├── 26-12-30_riemannHypothesis.tex
├── 27-01-01_riemannHypothesis.tex
└── 27-01-01_riemannHypothesis_diff.pdf
```
- The file that ends in `_diff.pdf` is the *marked PDF*: the current version of your paper, with the changes since the old version highlighted in red and blue.
- The other two are *snapshots*: the code of the whole project on a given date, in one single file. Most likely they will not compile inside this folder, but that is fine: they are not intended to be compiled, but rather to be compared with, and to be kept as a backup of your code.

There are two exceptions: in level 1 the snapshots are `zip` files, and in level 4 you don't need them, because git already keeps your old versions. If I'm honest with you, keeping snapshots when you use git is not a good practice, but I have met people (yes, coauthors of mine) to whom having this file gives peace of mind. If you are one of them, you can create it as in level 3.

**The first time**. In levels 1, 2 and 3 you can only compare with a snapshot that you already have. If you don't have any, create today's and come back when you have changed something. Do not compare two versions from the same day: their snapshots have the same name, so the second one replaces the first.

### Level 1: LaTeXDiff online

The idea is to upload both versions of your project to a website that marks the changes for you.

1. Create a `zip` file with everything you need to compile your paper (including, of course, `riemannHypothesis.tex`), but **do not include the `diff` folder**. Name it `27-01-01_riemannHypothesis.zip` and keep it in the `diff` folder. This is your snapshot: you will use it next time, and if you ever need the code from this version, just unpack it.
2. Go to [TheLaTeXLab's LaTeXDiff page](https://thelatexlab.com/latexdiff-online/), choose the option to upload a project and upload your two `zip` files: `26-12-30_riemannHypothesis.zip` as the original and `27-01-01_riemannHypothesis.zip` as the revised one.
3. Download the marked `tex` file and rename it to `27-01-01_riemannHypothesis_diff.tex`.
4. Put this file next to `riemannHypothesis.tex` and compile it there, because it still needs your images and your `.bib` file. Then move the marked PDF to the `diff` folder and delete the marked `tex` file.

#### Notes for level 1

- It does not matter if you work locally on your computer or in Overleaf: Overleaf [packs your project for you](https://www.overleaf.com/learn/how-to/Exporting_your_work_from_Overleaf%C2%A0).
- If you are comfortable using `latexpand`, you can use it to flatten each version of your project and compare the two `tex` files instead of the `zip` files.
- The website takes `zip` files of up to 5 MB, so this approach might not work if your project is very large.
- If privacy is a concern, maybe you want to skip this level. The website says that it discards your files immediately, but you are still uploading your project to someone else's server.

### Level 2: LaTeXDiff in Overleaf

LaTeXDiff is already installed in Overleaf, so you can use it directly from there. There are several ways to do it (a quick Google search will show you); this is the one I found to be the simplest. The idea is to use a file called `latexmkrc` to tell Overleaf to create the snapshot and the marked PDF every time you recompile.

#### Set it up (only once)

1. Check the settings of your project: the main document should be `riemannHypothesis.tex` and the compiler should be pdfLaTeX (most likely it is already this way).
2. Create a file at the **top level of your project, named exactly** `latexmkrc`, with the following code:

   ```perl
   use POSIX qw(strftime);

   # The snapshot to compare with: edit this line
   my $old = 'diff/26-12-30_riemannHypothesis.tex';

   my $doc  = 'riemannHypothesis';
   my $name = strftime('%y-%m-%d', localtime) . "_$doc";
   $go_mode = 1;   # rebuild on every recompile

   # Snapshot of the current version
   system("latexpand --keep-comments $doc.tex > $name.tex");

   # Marked PDF, if the old snapshot exists
   if (-e $old) {
       system("latexdiff $old $name.tex > marked.tex");
       $pdflatex = "pdflatex %O marked && cp %D ${name}_diff.pdf";
   }
   ```

3. Recompile. You will see your normal document, because there is nothing to compare with yet.
4. Click *Logs and output files*, scroll down to [*Other logs and files*](https://docs.overleaf.com/navigating-in-the-editor/generated-files) and download the `tex` file that starts with today's date. This is your first snapshot: upload it to the `diff` folder. In our example you did this on 30 December, so it is called `26-12-30_riemannHypothesis.tex`.

#### Compare versions (every time you need it)

1. Check that the `$old` line in `latexmkrc` has the name of the snapshot that you want to compare with, and recompile. The preview now shows the marked PDF.
2. Download the new snapshot and the marked PDF from *Other logs and files*, and upload both to the `diff` folder. **They are temporary and are recreated each time you recompile**, so download any version you want to keep.
3. To return to your normal document, change the line to `my $old = '';`.

#### Notes for level 2

- If you use track changes, accept any pending edits before comparing.
- Don't recompile while a snapshot is open in the editor, because Overleaf would try to compile that file instead. Open `riemannHypothesis.tex` or one of your sections first.
- With a free account, Overleaf only shows the last 24 hours of history, plus any versions you have labelled. This is a good reason to save a snapshot at every important point, such as a submission.
- If you only have a `zip` file of an older version, upload it to Overleaf as a separate project, add the same `latexmkrc` and recompile. Download the snapshot, rename it with the date of that version and upload it to the `diff` folder of your real project.

### Level 3: LaTeXDiff on your computer

This level is for you if you are comfortable installing things and running commands in a terminal. The idea is the same as in level 2, but the files are saved directly in the `diff` folder, so there is nothing to download or upload.

You need `latexpand` (puts all your sections into one file), `latexdiff` (marks the changes) and `latexmk` (creates the PDF). If you have a full TeX Live or MacTeX installation, you already have them.

{% details How to install the tools if you don't have them (levels 3 and 4) %}
With TeX Live (you may need `sudo`):
```bash
tlmgr install latexmk latexpand latexdiff git-latexdiff
```

On Debian or Ubuntu:
```bash
sudo apt install latexmk latexdiff texlive-extra-utils
```

On Windows with MiKTeX, install `latexmk`, `latexpand` and `latexdiff` from the MiKTeX Console, and also install Perl (for example, Strawberry Perl).

You only need `git-latexdiff` for level 4. If your TeX installation doesn't offer it, download the script from [its CTAN page](https://ctan.org/tex-archive/support/git-latexdiff) and put it in a folder that is in your `PATH`.
{% enddetails %}

Open a terminal in the top-level folder of your project, where `riemannHypothesis.tex` is. If this is your first snapshot, you only need steps 1 and 2.

1. Choose the old snapshot and set today's name:

   ```bash
   mkdir -p diff
   OLD=diff/26-12-30_riemannHypothesis.tex
   NAME=diff/$(date +%y-%m-%d)_riemannHypothesis
   ```

2. Create the snapshot of the current version:

   ```bash
   latexpand --keep-comments riemannHypothesis.tex > "$NAME.tex"
   ```

3. Create the marked PDF:

   ```bash
   latexdiff "$OLD" "$NAME.tex" > "${NAME}_diff.tex"
   latexmk -pdf -auxdir=diff/tmp -outdir=diff "${NAME}_diff.tex"
   ```

4. Delete the files that you don't need any more. The snapshot and the marked PDF stay:

   ```bash
   rm -r diff/tmp
   rm "${NAME}_diff.tex"
   ```

#### Notes for level 3

- Always run the commands from the top-level folder. Otherwise, LaTeX won't find the files in `src`.
- On Windows, use PowerShell 7.4 or newer, because older versions can save the files with the wrong encoding. Only step 1 is different:

  ```powershell
  mkdir -Force diff
  $OLD = "diff/26-12-30_riemannHypothesis.tex"
  $NAME = "diff/$(Get-Date -Format 'yy-MM-dd')_riemannHypothesis"
  ```

- If you have a copy of an older version, you can still create its snapshot. Unpack it somewhere and run this from your project, with the right path and date:

  ```bash
  (cd path/to/old/version && latexpand --keep-comments riemannHypothesis.tex) > diff/26-12-30_riemannHypothesis.tex
  ```

### Level 4: LaTeXDiff with git

This is the level that I use. If your project is already in git, every commit is a snapshot, so you only need to say which one you want to compare with. The tool [`git latexdiff`](https://ctan.org/pkg/git-latexdiff) does all the steps of level 3 for you. It is also part of the full TeX Live and MacTeX installations (otherwise, see the block in level 3). On Windows, use Git Bash, which comes with git.

#### Set it up (only once)

1. The command `git latexdiff` has a lot of options, so I keep the ones that I use in an alias called `git ld`. To have it too, add this to the file `.gitconfig` in your home folder (if it already has an `[alias]` section, add only the rest):

   ```ini
   [alias]
       ld = "!f() { \
           if [ $# -eq 4 ]; then versions=\"$1 $2\"; shift; else versions=\"$1\"; fi; \
           git latexdiff -v --quiet --latexmk --biber --allow-spaces \
               --type=CCHANGEBAR --math-markup=coarse \
               -c 'PICTUREENV=(?:picture|tikzcd|figure|tabularx|DIFnomarkup)[\\w\\d*@]*' \
               $versions --main \"$2\" -o \"$3\"; \
           }; f"
   ```

2. The files in `diff` can always be created again, so there is no need to commit them. Add the line `diff/` to the `.gitignore` file of your project.

{% details What you may want to change in the alias %}
- `--biber`: if your paper uses `bibtex`, replace it with `-b`.
- `--type=CCHANGEBAR`: the new text is blue and the deleted text is red, with a bar in the margin.
- `PICTUREENV=(...)`: the environments where the changes are not marked, because the marks usually break them. If another environment gives you problems, add it to the list.
{% enddetails %}

#### Compare versions (every time you need it)

1. Commit your changes.
2. Run `git log --format=reference` to see the list of your commits, with their dates. Each line starts with the code of a commit, such as `a1b2c3d`. Find the one that you want to compare with, in our example the last one from 30 December.
3. Write that code, the main file and the name of the marked PDF, in that order:

   ```bash
   git ld a1b2c3d riemannHypothesis.tex diff/27-01-01_riemannHypothesis_diff.pdf
   ```

If you don't want to look for codes, use **tags**. A tag is a name that you give to a commit, so it is a good way to mark important moments, such as a submission. You create it once (here is [the documentation](https://git-scm.com/book/en/v2/Git-Basics-Tagging)), and then you can write it instead of the code:

```bash
git tag submitted a1b2c3d
git ld submitted riemannHypothesis.tex diff/27-01-01_riemannHypothesis_diff.pdf
```

#### Notes for level 4

- To compare two old versions with each other, write both codes (or tags): `git ld a1b2c3d e4f5a6b riemannHypothesis.tex ...`
- To include the changes that you haven't committed yet, write `--` as the second version: `git ld a1b2c3d -- riemannHypothesis.tex ...`
- `git latexdiff` can only see the files that are in git. If you have new sections or images, run `git add` on them first.
- The `diff` folder must exist. Otherwise, you will not get the marked PDF.
- Tags stay on your computer until you push them. To share one with your coauthors, run `git push origin submitted`.

### If you don't like the result, or it doesn't compile

LaTeXDiff has many options. These are some of the most useful ones:

| Option                   | Effect                                                                         |
| ------------------------ | ------------------------------------------------------------------------------ |
| `--type=CCHANGEBAR`      | Red and blue text with a bar in the margin, instead of underline and strikeout |
| `--type=CHANGEBAR`       | Only the bar in the margin; the deleted text is not shown                      |
| `--math-markup=whole`    | Treats each changed equation as one unit                                       |
| `--graphics-markup=none` | Leaves changed images unmarked                                                 |

In level 1, the website offers some of them in its advanced options. In levels 2 and 3, write them right after `latexdiff`, for example `latexdiff --type=CCHANGEBAR "$OLD" ...`. In level 4, change them in the alias.

If the marked version doesn't compile, first check that both versions compile on their own. If they do, use `--math-markup=whole`, and if that isn't enough, try `--math-markup=off`. Also, if you move from level 2 to level 3 or 4, delete the `latexmkrc` file from your project, because it interferes with them.

This is the end of the fourth entry in this series. In [the next one](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/), I will talk about scripts to automate tasks and pack up your paper.
