---
layout: post
title: "An opinionated way of writing papers 3: Smart references"
date: 2026-12-29
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: en-gb
giscus_comments: true
last_updated: 2026-12-29
---

Puedes leer la versión en mexicano de esta entrada [aquí](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/).

{% details Introduction and list of entries (skip it if you come from the previous entry) %}
Many mathematicians I know approach writing in LaTeX in a very naive and straightforward way, just as they would write their handwritten notes. Even though I have nothing against this approach, I believe that writing in LaTeX is an intrinsically different task.

If you have worked with me doing mathematics, notably writing things in LaTeX, you know that I am very opinionated about how the code should be written. Not only does this give me peace of mind, I truly believe that it improves our productivity quite a lot. Therefore, I have decided to write a blog entry with an opinionated guide to writing LaTeX papers, and here we are.

**Disclaimer**: if you are a coauthor of mine, or even a friend, and anything that I say feels personal, I apologise in advance. It is not my intention to criticise. I know that many of these things matter more to LaTeX nerds like myself, and I am trying to make your life easier by sharing some nice tools. That said, this blog entry is a set of opinions, which means, of course, that you don't need to agree with all of them. But I believe that if you follow my practices (or at least those that make sense to you), your life will improve.

In the end, this turned out to be longer than I expected, so I split it into several blog entries. The entries are here:

- [An opinionated way of writing papers 1: Friendly code and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/)
- [An opinionated way of writing papers 2: Draft/final mode and margin notes](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/)
- [An opinionated way of writing papers 3: Smart references](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/) (you are here already)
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
{% enddetails %}

In this third entry, I will cover how to use your references smartly, with `hyperref`, BibTeX and `cleveref`.

## Opinion 4: Use your references smartly

I hope that, if you are reading this entry, you already use the package [`hyperref`](https://ctan.org/pkg/hyperref) to make your references clickable. If you don't, please start now. It is a game changer. These days we read most things on a screen, and this package makes it much easier to navigate your paper. That said, I just have a couple of pieces of advice about how to use it:
- **Load it at the end, or almost at the end**. The package `hyperref` redefines many commands, so it is important to load it after all the other packages. The only exception that I am aware of is [`cleveref`](https://ctan.org/pkg/cleveref), a very nice package that I will talk about [later](#opinion-5-use-cleveref-to-reference-things-smartly). If you use `cleveref`, load it after `hyperref`.
- **Make it pretty**. If you are preparing a paper, maybe this is not so relevant, because the journal will take care of many of the style components of the manuscript. But if your `pdf` is going to be the final form of your document (e.g. you are writing a thesis or uploading a preprint to arXiv), you might want to change the default settings of `hyperref`: in my opinion (remember, this is an opinionated guide), the default colours are very ugly. You do this with the command `\hypersetup`. I use the following settings:
```latex
\usepackage{hyperref}
\hypersetup{
  hidelinks,
  colorlinks  = true,    % Colours links instead of ugly boxes
  urlcolor    = blue,    % Colour of external hyperlinks
  linkcolor   = blue,    % Colour of internal links
  citecolor   = blue,    % Colour of citations
  pdfauthor   = { },     %
  pdfsubject  = { },     % Metadata of the PDF file
  pdftitle    = { },     %
}
```

A second strong opinion on the topic is that you should never write your references manually. Many of my colleagues just copy and paste their references from a previous paper on the topic and clean them up at the end. That means that if something was wrong once, it remains wrong forever. These days you should use [`bibtex`](https://ctan.org/pkg/bibtex) or [`biblatex`](https://ctan.org/pkg/biblatex) to manage your references. This blog entry is not intended to be a tutorial on how to use them; you can find wonderful tutorials online (see, for example, the [Overleaf tutorial on BibTeX](https://www.overleaf.com/learn/latex/Bibliography_management_with_bibtex) for a concrete introduction, [The Not So Short Introduction to LaTeX](https://tobi.oetiker.ch/lshort/lshort.pdf) (chapter 4) for a comprehensive and detailed one or, if you can read Slovene, [my notes](https://anteromontonio.github.io/MatTehUcbenik/latexliteratura)). I will, however, discuss the general idea, but first let me clarify some concepts. The word "BibTeX" is used to refer to three different things, which are often confused:
  1. The file format `.bib`, which is used to store the references. I will call this *the format*.
  2. The program `bibtex`, which is used to process the bibliography. I will call this *the backend*.
  3. The commands that you use in your `tex` files to cite, to print the reference list and to customise how they look. I will call this *the frontend*.

First, the easy one, but also the one that requires the most work from you as an author: *the format*. The `.bib` file is a plain text file where you write all your references, and it is the only file that you need to change if you want to add, remove or modify one of them. Think of it as a database. You usually do not need to fill in the database by hand, but rather by copying the information from reliable sources. In mathematics, the most common source is [MathSciNet](https://mathscinet.ams.org/mathscinet), which is a database of mathematical publications. You can search for the paper you want to cite and then copy the reference in BibTeX format. If you don't have access to MathSciNet, you can use its free tools: [MRLookup](https://mathscinet.ams.org/mathscinet/freetools/mrlookup), where you can search the database and get the `.bib` entry, or [MRef](https://mathscinet.ams.org/mathscinet/freetools/mref), where you can paste a reference copied from another paper and it will look it up in the database.

{% details This is what a typical entry looks like %}
```bibtex
@article {HubMocMon2025_SymmetriesVoltageOperations,
    AUTHOR = {Hubard, Isabel and Moch\'an, El\'ias and Montero, Antonio},
     TITLE = {Symmetries of voltage operations on polytopes, maps and
              maniplexes},
   JOURNAL = {European J. Combin.},
  FJOURNAL = {European Journal of Combinatorics},
    VOLUME = {126},
      YEAR = {2025},
     PAGES = {Paper No. 104132, 21},
      ISSN = {0195-6698,1095-9971},
   MRCLASS = {52B15 (05E18)},
  MRNUMBER = {4860806},
MRREVIEWER = {Frieder\ Ladisch},
       DOI = {10.1016/j.ejc.2025.104132},
       URL = {https://doi.org/10.1016/j.ejc.2025.104132},
}
```
{% enddetails %}

Most journals also offer this information for free on the web page of each paper. Now, if you work in my research area (symmetries of abstract polytopes and related objects), you might want to have a look at my new project [polyBib](https://anteromontonio.github.io/polyBib/), which is a database of references in this area, and it is free to use. You can search for a paper and get the BibTeX entry, or you can browse the references by topic. I will keep adding references to this database, so if you are working in this area, please consider using it (or even better, contribute to it!).

I said that this was not a tutorial on how to use BibTeX, so I will end the topic of the format with a recommendation: [JabRef](https://www.jabref.org/) is a free and open-source program to manage your bibliography. Your file remains a plain text file, but the program presents it as a database in a very neat way.

Now, *the backend*. I will be very brief on this one: there are mainly two programs that process your `bib` file and generate the bibliography, `bibtex` (the original grandpa) and [`biber`](https://ctan.org/pkg/biber) (the new kid on the block). I recommend using `biber`: it is more powerful and it is the default backend for `biblatex`. The only reason to use `bibtex` is if you are forced to use a journal template that does not support `biber`.

Finally, *the frontend*. This is what you write in your `tex` file, and it takes care of how the reference list and the citations look in your document. The original grandpa is not even a package: the commands `\bibliographystyle` and `\bibliography` come with LaTeX itself. There are at least two packages that improve on them: [`natbib`](https://ctan.org/pkg/natbib), which extends those commands and still uses `bibtex` as its backend, and [`biblatex`](https://ctan.org/pkg/biblatex), which replaces them completely. I personally use `biblatex` because it is very powerful and flexible, and it perfectly covers the needs of a math paper, or even a math thesis. I am aware that in other disciplines, notably those that cite by author and year, `natbib` is very popular.

Now, my personal setup: I have a very large `bib` file (about 300 entries) that I maintain using [JabRef](https://www.jabref.org/). I copy it into my `src` folder and load it in my `tex` file using the package `biblatex` and the backend `biber`. Once I finish the first draft, I ask JabRef to generate a `.bib` file with only the references that I have cited in my paper, and then I work with that file until the paper is finished. This way, I do not need to worry about the references that I am not using, and the `.bib` file is much smaller. It is common that I add new references during the revision process, and I always have to remember to add them back to the main `.bib` file. That said, in the next block I show you my personal settings for BibLaTeX:

{% details My personal BibLaTeX setup %}
```latex
%In the preamble
\usepackage[%
sorting=nyt, %
backend=biber, %
style=numeric,%
defernumbers=true,%
% sorting=ydnt,%
url=false,%
eprint=false,%
giveninits=true,
maxbibnames=9,%
% doi=false,%
isbn=false,%
sortcites = true,%
citestyle=numeric-comp,
]{biblatex}
\addbibresource{src/bib.bib} %this is my main file, bib.bib; replace the name accordingly

% ... the paper ... %
%then, when I want to print the reference list:
\printbibliography
```
{% enddetails %}

Now, I must warn you that some journals do not accept `biblatex`. For a long time, arXiv did not even process `.bib` files, but [now it does](https://info.arxiv.org/help/submit_tex.html), also if you use `biblatex`. In any case, in my experience, the workarounds are much easier once your references are in BibTeX format. I will cover this in [the blog entry about packing up your paper](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/).

If you made it this far and you have `hyperref` and BibTeX in your workflow, I am already happy. But now I will move on to one of the main motivations for writing these blog entries: the package [`cleveref`](https://ctan.org/pkg/cleveref).

## Opinion 5: Use cleveref to reference things smartly

Let me start by showing you the problem that [`cleveref`](https://ctan.org/pkg/cleveref) solves. Say that we have a proposition, Proposition 3.1, with the label `\label{prop:RHZeros}`. When we want to refer to it in our text, we write `Proposition~\ref{prop:RHZeros}` (notice the use of `~` to insert a non-breaking space). Now, when we finish our draft, we decide to upgrade this proposition to a theorem, so we change the declaration to `\begin{theorem}\label{prop:RHZeros}`. When we compile our document, the reference in the text will still say "Proposition 3.1" instead of "Theorem 3.1". This is a problem, because we have to go through all our text and change all the references manually, which is error-prone and tedious.

The package `cleveref` solves this problem by automatically determining the type of the reference and writing it in the text. In our example, we would write `\cref{prop:RHZeros}` and the output would be "Proposition 3.1" or "Theorem 3.1", depending on how we declared it. This is a very nice feature that saves us a lot of time and headaches.

However, the package is picky, and sometimes it can cause more headaches than it solves if it is not used carefully, so I intend to walk you through a setup that has worked for me for years.

First, **the order matters**: as I said before, `cleveref` should be loaded after `hyperref`, and it should also be loaded after all the other packages that define new environments. This is because `cleveref` needs to know about all the environments in order to reference them correctly. Notably, it should come after `amsthm` and `ntheorem` (if you use it), but also after `graphicx` and any package that deals with tables (yes! `cleveref` works for images and tables as well!). You should also load `cleveref` after `babel`, because it is aware of the language and it will translate the names of the environments accordingly. For this to work, the language has to be an option of the document class, as in the example below: writing only `\usepackage[spanish]{babel}` is not enough. In my personal setup, `cleveref` is usually the last package I load.

Now, one that is very easy to miss: **all your theorem definitions should come after `cleveref`**. In an oversimplified setup, it will go like this:

```latex
\documentclass[english]{article}
\usepackage{babel} % takes the language from the document class
\usepackage{amsmath}
\usepackage{amsthm}
\usepackage{hyperref}
\usepackage{cleveref}

% theorem definitions go after cleveref
\newtheorem{theorem}{Theorem}[section]
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{claim}{Claim}
```

Now, it is not uncommon that `cleveref` does not know the name of an environment, or that it knows only half of it. For example, for the claims defined above it guesses "claim", but not the plural, so a reference to two claims prints `??`. The command `\crefname` allows you to define the names of the environments. This is also very useful because the translations into Spanish are horrible (I am sorry, Spaniards, nobody calls a table "Cuadro"). You use this command as follows:
```latex
\crefname{claim}{claim}{claims}
\Crefname{claim}{Claim}{Claims}
```
These two commands work the same way: the first argument (`claim` in our example) is the name of the environment, the second argument is the singular form and the third argument is the plural form, because yes! you can use `\cref{claim:A,claim:B}` and it will output "claims 1 and 2" instead of "claim 1 and claim 2". The difference is that `\crefname` defines the names used by `\cref`, in lowercase, and `\Crefname` defines the names used by `\Cref`, which start with a capital letter (for example, for the beginning of a sentence).

One warning before I show you my setup: if your lemmas and propositions share the counter with your theorems (this is what `[theorem]` does in `\newtheorem{lemma}[theorem]{Lemma}`), recent versions of LaTeX make `cleveref` call all of them "Theorem". It happened to me with TeX Live 2026, while 2023 works fine, and [arXiv warns about it too](https://info.arxiv.org/help/faq/texlive.html). The `\AddToHook` lines in the block below solve this: every time a `lemma` begins, `\crefalias{theorem}{lemma}` tells `cleveref` that, inside that environment, whatever uses the counter `theorem` is a lemma.

{% details My minimal cleveref setup %}
```latex
%In the preamble of riemannHypothesis.tex
% ... all your other packages ... %
\usepackage{hyperref}
% capitalise: "Theorem 3.1" instead of "theorem 3.1"
% noabbrev:   "Figure 1" instead of "Fig. 1"
% nameinlink: the link includes the name, not only the number
\usepackage[capitalise,noabbrev,nameinlink]{cleveref}
\input{src/authThm.tex} % theorem environments, always after cleveref
```

```latex
%In src/authThm.tex
\theoremstyle{plain}
\newtheorem{theorem}{Theorem}[section]
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{corollary}[theorem]{Corollary}
\newtheorem{conjecture}{Conjecture}

\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}

\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}

% These environments share the counter of theorem. Without these lines,
% recent versions of LaTeX call all of them "Theorem" when you use \cref
\AddToHook{env/lemma/begin}{\crefalias{theorem}{lemma}}
\AddToHook{env/proposition/begin}{\crefalias{theorem}{proposition}}
\AddToHook{env/corollary/begin}{\crefalias{theorem}{corollary}}
\AddToHook{env/definition/begin}{\crefalias{theorem}{definition}}
\AddToHook{env/example/begin}{\crefalias{theorem}{example}}
\AddToHook{env/remark/begin}{\crefalias{theorem}{remark}}

% cleveref does not know the plural of this one: {environment}{singular}{plural}
\Crefname{conjecture}{Conjecture}{Conjectures}
```

```latex
%In the text
\cref{prop:RHZeros}               % Proposition 3.1
\cref{prop:RHZeros,lem:RHPrimes}  % Proposition 3.1 and Lemma 3.2
```
{% enddetails %}

Finally, let me discuss the last feature that I use from `cleveref`: the `poorman` option. The idea behind it is very simple: `cleveref` might not be accepted everywhere, so the `poorman` option creates a `sed` script that allows you to process your file and create a version of it that works as if `cleveref` had never been used. That is, it replaces every use of `\cref` with the corresponding `\ref` command and adds the word just before it. For example, if you have `\cref{prop:RHZeros}` in your text, after processing your file with the script you will have the equivalent of `Proposition~\ref{prop:RHZeros}`.

Now, the `poorman` script can turn into one of those headaches, so if you don't need to use it, don't use it. Otherwise, here is how to do it correctly:

1. Do this only when you are ready to submit your paper somewhere, once everything is written down.
2. Compile your paper a couple of times so that the necessary auxiliary files are created.
3. Add the option `poorman` to the options that you already have: `\usepackage[capitalise,noabbrev,nameinlink,poorman]{cleveref}`. Write it all in one line, otherwise the script will not remove `cleveref` from your file.
4. Comment out the line that loads `hyperref` and the whole `\hypersetup` block. For a reason that I don't understand, when `hyperref` is loaded the script is incomplete: it is missing precisely the lines that replace `\cref`.
5. Compile again. Assuming that your main file is `riemannHypothesis.tex`, this will create a file called `riemannHypothesis.sed` in the same folder. If you use other commands from `hyperref`, such as `\href`, you will see some errors, but the script will be created anyway.
6. Remove the option `poorman`, so that the script is not overwritten, and uncomment `hyperref` and `\hypersetup`.
7. Process each of your files with the script. For example, for the file `historyRH.tex` you can run the following command in your terminal (the `grep` at the end deletes the `\AddToHook` lines from the setup above, because the script does not know about `\crefalias`):
```bash
sed -f riemannHypothesis.sed src/historyRH.tex | grep -v crefalias > src/historyRH_nocleveref.tex
```

You will end up with a bunch of files with `_nocleveref` in their name that you can submit to the journal. Of course, this sounds like unnecessary work. A smarter approach is to first use `latexpand` (as described in [the first entry in this series](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/)) to create a single file with all the content of your paper, and then run the script on that file:
```bash
latexpand riemannHypothesis.tex > riemannHypothesis_full.tex
sed -f riemannHypothesis.sed riemannHypothesis_full.tex | grep -v crefalias > riemannHypothesis_nocleveref.tex
```
This way you will have a single file to submit and you will not need to worry about multiple files. In [the fifth entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/), there is a script that does all this for you.

Notice that this approach is non-destructive: you get new files without `cleveref`, but your original code remains the same, `cleveref` included. In my opinion, this should be the general approach all the time, not only with `poorman`: never destroy the code that you use to generate new files.

This is the end of the third entry in this series. As before, I leave a block underneath with the setup of the `riemannHypothesis` project once we implement what we have discussed in this entry.

{% details The complete preamble, now with references %}
This is the main file from [the previous entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/), `riemannHypothesis.tex`, with the three new packages: `biblatex`, `hyperref` and `cleveref`, in that order. Your references go in `src/riemannHypothesis.bib`, the theorem environments from the `cleveref` block above go in `src/authThm.tex`, and `src/authCmd.tex` stays the same.
```latex
% Change "draft" to "final" to hide the line numbers, the labels and the notes
\documentclass[12pt,draft,english]{amsart}

% Language
\usepackage{babel} % takes the language from the document class
\usepackage{csquotes} % biblatex recommends it if you use babel

% Mathematics
\usepackage{amssymb,mathtools} % amsart already loads amsmath and amsthm

\usepackage{xcolor}
\usepackage{ifdraft}

% Images
\usepackage{graphicx} % add the option "final" to see the images in draft mode
\graphicspath{ {img/} }

% Line numbers
\usepackage[pagewise,modulo,mathlines]{lineno}
\renewcommand{\linenumberfont}{\normalfont\bfseries\scriptsize\color{cyan}}
\ifoptionfinal{}{\linenumbers}

% Labels
\usepackage[notcite,notref,color]{showkeys}

% Notes
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
\makeatletter
\providecommand\@dotsep{5} % amsart needs it for \listoftodos in older versions of LaTeX
\makeatother

% Bibliography
\usepackage[
  backend=biber,
  style=numeric,
  citestyle=numeric-comp,
  sorting=nyt,
  sortcites=true,
  defernumbers=true,
  giveninits=true,
  maxbibnames=9,
  url=false,
  eprint=false,
  isbn=false,
]{biblatex}
\addbibresource{src/riemannHypothesis.bib}

% Links: almost at the end
\usepackage{hyperref} % add the option "final" to have links in draft mode
\hypersetup{
  hidelinks,
  colorlinks  = true,
  urlcolor    = blue,
  linkcolor   = blue,
  citecolor   = blue,
  pdfauthor   = { },
  pdfsubject  = { },
  pdftitle    = { },
}

% Smart references: always after hyperref
\usepackage[capitalise,noabbrev,nameinlink]{cleveref}

\input{src/authCmd.tex} % commands
\input{src/authThm.tex} % theorem environments, always after cleveref

\begin{document}
% your title and abstract here
\listoftodos\relax

\input{src/intro.tex}
\input{src/preliminaries.tex}
\input{src/historyRH.tex}
\input{src/proofRH.tex}

\printbibliography
\end{document}
```
{% enddetails %}
