---
layout: post
title: "An opinionated way of writing papers 1: Friendly code and file structure"
date: 2026-12-27
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: en-gb
giscus_comments: true
last_updated: 2026-12-27
---

Puedes leer la versión en mexicano de esta entrada [aquí](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/).

Many mathematicians I know approach writing in LaTeX in a very naive and straightforward way, just as they would write their handwritten notes. Even though I have nothing against this approach, I believe that writing in LaTeX is an intrinsically different task.

If you have worked with me doing mathematics, notably writing things in LaTeX, you know that I am very opinionated about how the code should be written. Not only does this give me peace of mind, I truly believe that it improves our productivity quite a lot. Therefore, I have decided to write a blog entry with an opinionated guide to writing LaTeX papers, and here we are.

**Disclaimer**: if you are a coauthor of mine, or even a friend, and anything that I say feels personal, I apologise in advance. It is not my intention to criticise. I know that many of these things matter more to LaTeX nerds like myself, and I am trying to make your life easier by sharing some nice tools. That said, this blog entry is a set of opinions, which means, of course, that you don't need to agree with all of them. But I believe that if you follow my practices (or at least those that make sense to you), your life will improve.

In the end, this turned out to be longer than I expected, so I split it into several blog entries. In this first one, I will cover some basic ideas about writing code and the file structure of your project. The entries are here:

- [An opinionated way of writing papers 1: Friendly code and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/) (you are here already)
- [An opinionated way of writing papers 2: Draft/final mode and margin notes](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/)
- [An opinionated way of writing papers 3: Smart references](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/)
- [An opinionated way of writing papers 4: Version control and LaTeXDiff](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/)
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

## Opinion 0: Write friendly code.

This one is very simple: whenever you write in LaTeX, write code that is easy for everyone to read. Some good practices are the following:

**Write one sentence per line**. In LaTeX, a new line does not start a new paragraph unless there is an empty line in between. That way, code like
``` latex
This is my very first sentence.
This is another sentence that explains the first one further.
Now I am still discussing the same idea;
it would be a disaster if this became a new paragraph.
```
renders just as you would expect:

This is my very first sentence. This is another sentence that explains the first one further. Now I am still discussing the same idea; it would be a disaster if this became a new paragraph.

**Write tables and images in separate files**. Yes, we know, you are very good at using `tikz`, but honestly, we prefer to see your end result in the `pdf` over the 200 lines of code that you wrote to make it. Therefore, create your image in a separate file and use `\input` just as you would use `\includegraphics` if it were an image file. The same applies to tables: everything that goes between `\begin{tabular}` and `\end{tabular}` (including those two lines) should be in a separate file, so that the code for your table in the files that we actually read looks like this:
``` latex
\begin{table}
\centering
\input{myTable.tex}
\caption{This is my table}
\end{table}
```

**Use proper, up-to-date LaTeX code**. In this [very short document](https://mirror.kumi.systems/ctan/info/l2tabu/english/l2tabuen.pdf) there is a list of obsolete LaTeX commands and packages, but I will go over some very common ones:
- Never, and I repeat, **never** use `$$` for displayed mathematics; always use `\[` and `\]` or the `equation` environment.
- Do not use `\def` to define commands; use `\newcommand` or, even better, `\NewDocumentCommand` (see [the official documentation](https://www.latex-project.org/publications/2021-JAW-TUB-tb130wright-newdoccmd.pdf) for a comparison and an explanation of the differences, and [this document](https://texdoc.org/serve/usrguide/0) for a tutorial on how to use it).
- Stop using `{\bf Bold text}` or `{\it Italic text}`, and use `\textbf{Bold text}` and `\textit{Italic text}` instead.
- Always load the AMS packages: [`amsmath`](https://ctan.org/pkg/amsmath) for equations, [`amssymb`](https://ctan.org/pkg/amsfonts) for symbols and [`amsthm`](https://ctan.org/pkg/amsthm) for theorems. Add [`mathtools`](https://ctan.org/pkg/mathtools) too: it extends `amsmath` (and loads it for you).
- Use the `booktabs` package for your tables; they look prettier (see [the documentation](https://ctan.org/pkg/booktabs?lang=en)).

## Opinion 1: Folders and file structure.

Writing a paper in a single file is a disaster, particularly if you use something like Dropbox (more on that in [my entry about git](https://anteromontonio.github.io/blog/2026/git-for-mathematicians/)). Splitting your code into several files gives you more control, and it makes it notably easier to find mistakes and to make changes quickly.

**Pick a *descriptive* identifier for your paper**. Avoid using `paper`, `paper 2` or `draftWithEdos`. For the purpose of this blog entry, I am going to use `riemannHypothesis` as the identifier of the paper. This way, you can identify your project among your files, and your coauthors can do the same among theirs.

**Create a folder with the identifier as its name**. Ideally, this should be a git repository (more on this in [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/)), but at the very least it should be the place to find everything related to your paper, from the LaTeX code to the referee reports and the final version of the paper.

**Create a main `.tex` file**. This is the file that you will compile with LaTeX. I often name it after the identifier, so in this case it will be `riemannHypothesis.tex`. When you compile it, you will get `riemannHypothesis.pdf`. *This should be the only `.tex` file at the top level of your project's folder*.

**Create auxiliary folders**. This depends on taste, but I usually have three folders:

- `src`: every other LaTeX file that you will use that is not the main file.
- `img`: the figures.
- `diff`: the LaTeXDiff files (more on this in [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/)).

Sometimes I merge the `src` and `img` folders, especially if I know that I won't have many figures.

Now that you have the folders, let's fill them up. In the main folder you put everything that is related to the paper but is not part of it: referee reports, cover letters, relevant references (not the `bib` file, but rather the `pdf` files of previous papers on the topic) and anything else that you want to have at hand. The `img` folder should be self-explanatory: every file that you use to produce images (`tex`, `png`, `pdf`, `svg`...) should go there.

If you use the package [`graphicx`](https://ctan.org/pkg/graphicx) for your images, you can use the command `\graphicspath` to tell LaTeX to look for them in the `img` folder:
``` latex
\usepackage{graphicx}
\graphicspath{ {img/} }
```
That way, you can write `\includegraphics{zetaPlot}` instead of `\includegraphics{img/zetaPlot}`, and if you ever rename the folder, you only need to change one line. Keep in mind that this only works with `\includegraphics`: if you have the code of an image in a separate file, you still need to write the whole path, as in `\input{img/criticalStrip.tex}`.

I will cover the `diff` folder in [the fourth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/), so let us focus on what goes into `src`.

In short, these are all the files that `riemannHypothesis.tex` will include. I usually have the following:

**One file per section of the paper**. Yes, one file per section. These files are not supposed to be super long, so get rid of the idea of writing the whole paper in one single file. Avoid calling these files `section1.tex` or `firstSection.tex`, and use descriptive names instead: `intro.tex`, `preliminaries.tex`, `historyRH.tex`, `proofRH.tex`. That way, whenever you need to make a change to the paper, you can quickly find the file that you need to edit.

**Files for the preamble**. In principle, you could create your own `MyPaper.sty` with your usual preamble and then load it as a package, but I seriously advise against it. Most likely you will submit your paper to a journal at some point, and having flexibility in what you load in the preamble is a good idea. I usually split it into three parts:

- A file `authPkg.tex` with the packages that you usually use. You should keep this file as short as possible. Yes, I know it is tempting to load a bunch of packages, but this will be a headache if the journal you submit to does not support some of them. That said, I usually don't use this file myself: I rather put its contents directly in the main file, `riemannHypothesis.tex`.
- A file `authCmd.tex` with the commands that you usually use. Here you put all the lines of the form `\newcommand{}{}` or, rather, `\NewDocumentCommand{}{}{}`. **Remember: you should never use** `\def` **for this purpose**. If you define new environments or personalise your writing in any way, this is the place to do it.
- A file `authThm.tex` with your theorem environments. This one is very specific to mathematicians. Some journals define their own environments for theorems, lemmas, etc., and these are not necessarily the ones provided by the `amsthm` package. Therefore, I usually keep whatever I define in a separate file; that way, I can just comment out the line that loads that file if necessary.

This last point shows why using several files is a good idea. If your document `riemannHypothesis.tex` contains a simple preamble and a lot of lines using `\input{}` to include other files, it is very easy to reorganise, comment or uncomment lines and therefore adapt your paper to different purposes.

In the end, your file structure should look like this:
``` text
riemannHypothesis/
├── riemannHypothesis.tex
├── riemannHypothesis.pdf
├── coverLetter.pdf
├── refereeReport1.pdf
├── riemann1859.pdf
├── src/
│   ├── authPkg.tex
│   ├── authCmd.tex
│   ├── authThm.tex
│   ├── intro.tex
│   ├── preliminaries.tex
│   ├── historyRH.tex
│   ├── proofRH.tex
│   ├── tableZeros.tex
│   └── riemannHypothesis.bib
├── img/
│   ├── criticalStrip.tex
│   └── zetaPlot.pdf
└── diff/
    └── % More on this in the fourth entry
```

Now, a fair reaction to this would be "what a mess, that is completely unnecessary", and to some extent, I agree. You definitely do not need to do all this, but believe me, once you get used to it, it is much easier to navigate your paper.

If you (like me) have a coauthor who is opposed to having a lot of files, I have a solution for you: use `latexpand` (see [here](https://www.ctan.org/pkg/latexpand?lang=en)). This is a command line tool that takes a main `.tex` file and expands all the `\input{}` commands into one single file. It is very easy to use, and very useful if you want to send your paper to an unreasonable coauthor or, more importantly, to a journal that does not accept multiple files. This tool is probably already installed on your system, and it also has the advantage that it strips all the embarrassing comments that you have in your code.

I will finish here because I intend to keep this short and simple, but in [the next blog entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/) I will cover some useful packages that will make your life easier.
