---
layout: post
title: "An opinionated way of writing papers 2: Draft/final mode and margin notes"
date: 2026-12-28
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: en-gb
giscus_comments: true
last_updated: 2026-12-28
---

Puedes leer la versión en mexicano de esta entrada [aquí](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/).

{% details Introduction and list of entries (skip it if you come from the previous entry) %}
Many mathematicians I know approach writing in LaTeX in a very naive and straightforward way, just as they would write their handwritten notes. Even though I have nothing against this approach, I believe that writing in LaTeX is an intrinsically different task.

If you have worked with me doing mathematics, notably writing things in LaTeX, you know that I am very opinionated about how the code should be written. Not only does this give me peace of mind, I truly believe that it improves our productivity quite a lot. Therefore, I have decided to write a blog entry with an opinionated guide to writing LaTeX papers, and here we are.

**Disclaimer**: if you are a coauthor of mine, or even a friend, and anything that I say feels personal, I apologise in advance. It is not my intention to criticise. I know that many of these things matter more to LaTeX nerds like myself, and I am trying to make your life easier by sharing some nice tools. That said, this blog entry is a set of opinions, which means, of course, that you don't need to agree with all of them. But I believe that if you follow my practices (or at least those that make sense to you), your life will improve.

In the end, this turned out to be longer than I expected, so I split it into several blog entries. The entries are here:

- [An opinionated way of writing papers 1: Friendly code and file structure](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/)
- [An opinionated way of writing papers 2: Draft/final mode and margin notes](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/) (you are here already)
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
{% enddetails %}

In this second entry, I will cover the `draft` and `final` modes and how to use your margins for notes.

## Opinion 2: Work on your draft as if it were the final version.

With this opinion, I do not mean that you should write everything perfectly from the beginning and never go back. That is not how we write anything, especially not mathematics. What I mean is that, at every step of the writing process, if you squint and ignore what is written, your document should look like a final version, or be able to look like one quickly. In short, I am talking about form, not content.

To begin with, you should be aware that the most common document classes in LaTeX for papers (`article` and `amsart`) admit the options `draft` and `final`. That is, at the top of your `riemannHypothesis.tex` file (your main file, see [the previous blog entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/) for context), you will find a line like this:
```latex
\documentclass[12pt]{amsart} % or \documentclass[12pt]{article} if you live in the previous century, but fine... (kidding)
```
If you add the `draft` option or the `final` option, you will be able to switch between the two modes. For example, if you write
```latex
\documentclass[12pt,draft]{amsart}
```
then your document will be compiled in `draft` mode, which means that the overfull boxes will be marked in the margins, you will not see the images (they will be replaced by a box with the name of the image) and it won't have hyperlinks; it will also compile faster. On the other hand,
```latex
\documentclass[12pt,final]{amsart}
```
will compile the document in `final` mode, which means that you will see the images and you will not see the marks of the overfull boxes in the margins.

{% details Want to see the images in `draft` mode? %}
If you want the images to be displayed in `draft` mode, you can load the `graphicx` package with the option `final`, like this:
```latex
\documentclass[draft]{article}
\usepackage[final]{graphicx}
```
or like this:
```latex
\PassOptionsToPackage{final}{graphicx}
\documentclass[draft]{article}
```
if any of your other packages loads `graphicx` and you get an `Option clash for package graphicx` error.
A similar solution works for the package `hyperref` if you want to have hyperlinks in `draft` mode.
{% enddetails %}

More importantly: some packages will behave differently depending on whether you are in `draft` mode or `final` mode, and this is precisely what we should exploit. Keep in mind that using no option is not the same as using `final`: the document looks the same, but the packages that I discuss below only hide things if you explicitly write `final`. So the workflow is very simple: use the option `draft` while you write, and change it to `final` when you finish.

## Opinion 3: Use your margins smartly.

In this opinion, I will discuss the packages [`lineno`](https://ctan.org/pkg/lineno), [`showkeys`](https://ctan.org/pkg/showkeys) and [`todonotes`](https://ctan.org/pkg/todonotes). These packages handle line numbers, labels and notes in the margins, respectively.

The package [`lineno`](https://ctan.org/pkg/lineno) does one thing, and it does it well: it adds line numbers to your document. This is very useful when you are writing a draft and you want to refer to a specific line in the document. For example, if you are writing a paper with a coauthor and you want to ask them to check a specific line, you can say "please check line 42" instead of "please check the second paragraph on page 3".

I usually load it as follows:
```latex
\usepackage{xcolor} % for the colour of the line numbers
\usepackage[pagewise,modulo,mathlines]{lineno}
\linenumbers
\renewcommand{\linenumberfont}{\normalfont\bfseries\scriptsize\color{cyan}}
```

The options are self-explanatory: `pagewise` means that the line numbers will restart at 1 on each page, `modulo` means that the line numbers will be printed every 5 lines, and `mathlines` means that the lines of displayed mathematics will be numbered as well. Sometimes I include the option `switch` to have the line numbers on one side of the page or the other depending on whether the page is even or odd, but always on the outermost side, away from the binding (useful for printing). The options `left` and `right` force the line numbers to be on the left or right side of the page, respectively, and the option `switch*` behaves similarly to `switch` but keeps the line numbers next to the binding. The command `\linenumbers` activates the line numbers, and the command `\renewcommand{\linenumberfont}{...}` changes the font of the line numbers. I usually use a small font in a different colour to make them less obtrusive.

Unfortunately, this package does not change its behaviour depending on whether you are in `draft` or `final` mode, but of course LaTeX has an alternative: the package [`ifdraft`](https://ctan.org/pkg/ifdraft). This package allows you to check whether you are in `draft` or `final` mode and change the behaviour of your document accordingly. For example, you can use it to load `lineno` and remove the line numbers if you are in `final` mode with the following code:
```latex
\documentclass[final]{amsart}   % remove "final" to show line numbers

\usepackage[pagewise,modulo,mathlines]{lineno}
\usepackage{ifdraft}

% \ifoptionfinal{if final is given}{if final is not given}
\ifoptionfinal{}{\linenumbers}

% Or if you want the line numbers ONLY if the draft option is given, use:
% \ifoptiondraft{if draft is given}{if draft is not given}
%\ifoptiondraft{\linenumbers}{}

\begin{document}
% your content here
\end{document}
```
Of course, the package [`ifdraft`](https://ctan.org/pkg/ifdraft) can be used to change the behaviour of any package, not only `lineno`.

Now we move on to the package [`showkeys`](https://ctan.org/pkg/showkeys). This package shows the labels of your references in the margins. This is very useful when you are writing a draft and you want to check whether you have used the correct label for a reference. For example, if you have a theorem with the label `\label{thm:main}`, it will print the label in the `pdf`, next to the theorem. So if you want to reference the theorem somewhere else, you don't need to go to the code: you can get the label from the `pdf`. I usually load it with:
```latex
\usepackage[notcite,notref,color]{showkeys}
%\definecolor{labelkey}{rgb}{0,0,1}   % to change the colour of the labels, in this case to blue
```
and the options are very simple: `notcite` means that the labels will not be printed when you use the command `\cite{...}`, and similarly for `notref` and the command `\ref{...}` (so that the labels are only shown where they are created, not where they are used). The option `color` prints the labels in a different colour from the text so that they are less intrusive (the default is a shade of grey). As for the `final`/`draft` options, the default behaviour of this package is that the labels will be hidden if you are in `final` mode, and shown if you are in `draft` mode or if no option is given. Of course, you can use the package `ifdraft` to customise this behaviour.

To end this blog post, I want to bring to your attention a common workflow: a coauthor of yours wants to add a comment to your draft, so they add a line like
```latex
\textcolor{red}{A comment in the middle of your text that will be printed in red so that you read it and answer it.}
```
In principle, there is nothing wrong with this, but this wouldn't be an opinionated blog post if I had no opinions on it. Imagine that you delete `\textcolor{red}` but forget to delete the comment. Now the comment blends into your paper and finding it will be a headache. Or even worse: you forget to delete it altogether and you submit your paper with the comment inside. To avoid this, I recommend using the package [`todonotes`](https://ctan.org/pkg/todonotes). This package allows you to add notes in the margins of your document, which are easy to spot and easy to delete.

I usually load it with:
```latex
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
```
The option `colorinlistoftodos` means that the notes will be coloured in the list of to-dos; `loadshadowlibrary` loads the shadow library, so that the notes can have a small shadow that makes them more visible; and `obeyFinal` means that the notes will be hidden if you are in `final` mode. The second line adds some customisation: `fancyline` means that the notes will have a fancy arrow connecting them to the text, `bordercolor=gray` means that the border of the notes will be grey, `shadow` means that the notes will have a shadow, and `size=\scriptsize` means that the notes will be printed in a smaller font.

Once you have loaded it, you can add a note in the margin with the command `\todo{...}`. For example, if you want to add a note that says "Check this proof", you can write:
```latex
\todo{Check this proof}
```
You can also add a note with a specific colour with the command `\todo[color=green]{...}`.

The command `\listoftodos` will add a list of all the notes at the place where you put it. This is very useful to have an overview of all the notes in your document. I usually put it just after the abstract. If you use `amsart`, write `\listoftodos\relax` instead; otherwise, the command will swallow the first letter of the text that follows.

The package `todonotes` also has a command `\missingfigure[<options>]{<text>}` that allows you to add a placeholder for a figure that is missing; you would then replace this line with the command `\includegraphics{...}` or something equivalent. This is very useful when you are writing a draft and you want to add a figure later. The placeholder will be printed in the body of the page, where the figure will go, so it is easy to spot. For example, if you want to add a placeholder for a picture of a cat, you can write:
```latex
\begin{figure}
\missingfigure[figwidth=0.5\textwidth]{ToDo: A picture of a cat}
\caption{A picture of a cat}
\end{figure}
```
Be careful with this one: in `final` mode the placeholder will be hidden, but its caption will not, so make sure that you have no missing figures left before you submit your paper.

I must confess that I use this package heavily, and with some personal customisation that allows my coauthors to add notes in the margins with a single command, in such a way that each author gets a different colour for their notes. If you want to check the actual setup, feel free to expand the first block below; in the second one you will find the complete preamble, split into files and ready to copy. I will end the entry here in order to keep it simple. In [the next entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/), I will discuss the package [`cleveref`](https://ctan.org/pkg/cleveref) and how to use your references smartly.

{% details My usual setup for the `todonotes` package %}
```latex
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
\NewDocumentCommand{\authornote}{m m s m}{\IfBooleanTF{#3}%
    {\todo[inline, color=#2]{\textbf{#1:} #4}}%
    {\todo[color=#2]{\textbf{#1:} #4}}}
\NewDocumentCommand{\autA}{}{\authornote{Author A}{blue!25}}
\NewDocumentCommand{\autB}{}{\authornote{Author B}{red!25}}
\NewDocumentCommand{\autC}{}{\authornote{Author C}{green!25}}
\NewDocumentCommand{\missingref}{O{?}}{\todo[color=gray!30]{Reference (#1)}}
```
Now the explanation: the first two lines are the same as before. The next command, `\authornote`, takes four arguments: the name of the author, the colour of the note, an optional `*` that indicates whether the note should be inline or not, and the text of the note. The next three lines define three new commands, `\autA`, `\autB` and `\autC`, that are shortcuts for `\authornote` with different names and colours. Now you can use `\autA{This is a note from author A}` to add a note in the margin that says "Author A: This is a note from author A" in blue, and similarly for `\autB` and `\autC`. You can also use `\autA*{This is an inline note from author A}` to add a larger inline note that says "Author A: This is an inline note from author A" in blue (and, of course, similarly for `\autB*` and `\autC*`).

I usually replace the strings `autA` and `Author A` with the actual names of the authors (but remember that the names of commands in LaTeX can't contain numbers), so that instead of `\NewDocumentCommand{\autA}{}{\authornote{Author A}{blue!25}}` I usually write:
```latex
\NewDocumentCommand{\tero}{}{\authornote{Tero}{blue!25}}
```
and I can use the commands `\tero` and `\tero*` to add margin and inline notes authored by me.

The last line defines a new command `\missingref` with an optional argument `<Arg>` that adds a note in the margin that says "Reference (`<Arg>`)" with a grey background. You can use this command to mark missing references in your document. It is useful when you know that the reference exists but you don't want to break your writing flow by stopping to find it and add it. For example, I use `\missingref[ARP]` quite a lot to mark that I need to add a reference to the book *Abstract Regular Polytopes*, but I don't want to go into the pleasure of jumping to read ARP to find the reference.
{% enddetails %}

{% details The complete preamble, split into files %}
This is how everything fits in the [folder structure from the previous entry](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/). As I said there, I put the packages directly in the main file, `riemannHypothesis.tex`, instead of using `src/authPkg.tex`. The commands from the previous block (`\authornote`, `\tero`, `\missingref`...) go in `src/authCmd.tex`, and your theorem environments go in `src/authThm.tex`. So your main file looks like this:
```latex
% Change "draft" to "final" to hide the line numbers, the labels and the notes
\documentclass[12pt,draft]{amsart}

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

\input{src/authCmd.tex} % commands
\input{src/authThm.tex} % theorem environments

\begin{document}
% your title and abstract here
\listoftodos\relax

\input{src/intro.tex}
\input{src/preliminaries.tex}
\input{src/historyRH.tex}
\input{src/proofRH.tex}
\end{document}
```
{% enddetails %}
