---
layout: post
title: "Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen"
date: 2026-12-28
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: es-mx
giscus_comments: true
last_updated: 2026-12-28
---

You can read the English version of this post [here](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-2/).

{% details Introducción y lista de entradas (sáltatela si vienes de la entrada anterior) %}
Muchos matemáticos que conozco escriben en LaTeX de una manera muy ingenua y directa, tal como escribirían sus notas a mano. Aunque no tengo nada en contra de eso, creo que escribir en LaTeX es una tarea intrínsecamente distinta.

Si has trabajado conmigo haciendo matemáticas, sobre todo escribiendo en LaTeX, sabes que tengo opiniones muy tercas sobre cómo se debe escribir el código. Hacerlo de cierta manera no solo me da tranquilidad: de verdad creo que mejora bastante nuestra productividad. Por eso decidí escribir una entrada con una guía, llena de opiniones, para escribir artículos en LaTeX, y aquí estamos.

**Aclaración**: si eres coautor mío, o incluso mi amigo, y algo de lo que digo se siente personal, te pido una disculpa de antemano. No es mi intención criticar. Sé que muchas de estas cosas nos importan más a los ñoños de LaTeX como yo, y lo que intento es hacerte la vida más fácil compartiendo algunas herramientas útiles. Dicho esto, esta entrada es un conjunto de opiniones, y eso significa, por supuesto, que no tienes que estar de acuerdo con todas. Pero creo que si sigues mis prácticas (o al menos las que te hagan sentido), tu vida va a mejorar.

Al final, esto quedó más largo de lo que esperaba, así que lo dividí en varias entradas. Las entradas son estas:

- [Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/)
- [Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/) (ya estás aquí)
- [Cómo escribir artículos en LaTeX, según mis nervios 3: Referencias inteligentes](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/)
- [Cómo escribir artículos en LaTeX, según mis nervios 4: Control de versiones y LaTeXDiff](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/)
- [Cómo escribir artículos en LaTeX, según mis nervios 5: Scripts para automatizar tareas y empaquetar tu artículo](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/)

Estas son las opiniones que vas a encontrar en ellas:

- [Opinión 0: Escribe código amigable](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/#opinión-0-escribe-código-amigable)
- [Opinión 1: Carpetas y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/#opinión-1-carpetas-y-estructura-de-archivos)
- [Opinión 2: Trabaja en tu borrador como si fuera la versión final](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/#opinión-2-trabaja-en-tu-borrador-como-si-fuera-la-versión-final)
- [Opinión 3: Usa tus márgenes de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/#opinión-3-usa-tus-márgenes-de-manera-inteligente)
- [Opinión 4: Usa tus referencias de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/#opinión-4-usa-tus-referencias-de-manera-inteligente)
- [Opinión 5: Usa cleveref para citar cosas de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/#opinión-5-usa-cleveref-para-citar-cosas-de-manera-inteligente)
- [Opinión 6: Usa el control de versiones de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/#opinión-6-usa-el-control-de-versiones-de-manera-inteligente)
- [Opinión 7: Deja que un script haga la parte aburrida](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/#opinión-7-deja-que-un-script-haga-la-parte-aburrida)
{% enddetails %}

En esta segunda entrada voy a hablar de los modos `draft` y `final`, y de cómo usar tus márgenes para poner notas.

## Opinión 2: Trabaja en tu borrador como si fuera la versión final.

Con esta opinión no quiero decir que tengas que escribir todo perfecto desde el principio y nunca regresar a corregir. Así no escribimos nada, y mucho menos matemáticas. Lo que quiero decir es que, en cada paso del proceso de escritura, si cierras los ojos un poquito e ignoras lo que está escrito, tu documento debería parecer una versión final, o poder parecerlo rápidamente. En pocas palabras, hablo de la forma, no del contenido.

Para empezar, debes saber que las clases de documento más comunes en LaTeX para artículos (`article` y `amsart`) aceptan las opciones `draft` y `final`. Es decir, al inicio de tu archivo `riemannHypothesis.tex` (tu archivo principal, aquí [la entrada anterior](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/) para más contexto) vas a encontrar una línea como esta:
```latex
\documentclass[12pt]{amsart} % o \documentclass[12pt]{article} si vives en el siglo pasado, pero bueno... (es broma)
```
Si agregas la opción `draft` o la opción `final`, puedes cambiar entre los dos modos. Por ejemplo, si escribes
```latex
\documentclass[12pt,draft]{amsart}
```
tu documento se va a compilar en modo `draft`. Esto quiere decir que vas a ver marcadas en los márgenes las líneas que se salen de su caja (las famosas *overfull boxes*), no vas a ver las imágenes (en su lugar aparece un recuadro con el nombre de la imagen) y no vas a tener hipervínculos; además, compila más rápido. Por otro lado,
```latex
\documentclass[12pt,final]{amsart}
```
va a compilar el documento en modo `final`, es decir, vas a ver las imágenes y no vas a ver las marcas de las *overfull boxes* en los márgenes.

{% details ¿Quieres ver las imágenes en modo `draft`? %}
Si quieres que las imágenes aparezcan en modo `draft`, puedes cargar el paquete `graphicx` con la opción `final`, así:
```latex
\documentclass[draft]{article}
\usepackage[final]{graphicx}
```
o así:
```latex
\PassOptionsToPackage{final}{graphicx}
\documentclass[draft]{article}
```
si alguno de tus otros paquetes carga `graphicx` y te sale el error `Option clash for package graphicx`.
Una solución parecida funciona para el paquete `hyperref` si quieres tener hipervínculos en modo `draft`.
{% enddetails %}

Más importante aún: algunos paquetes se comportan distinto dependiendo de si estás en modo `draft` o en modo `final`, y eso es justo lo que hay que aprovechar. Ten en cuenta que no usar ninguna opción no es lo mismo que usar `final`: el documento se ve igual, pero los paquetes de los que hablo abajo solo esconden cosas si escribes `final` explícitamente. Así que el workflow es muy simple: usa la opción `draft` mientras escribes, y cámbiala a `final` cuando termines.

## Opinión 3: Usa tus márgenes de manera inteligente.

En esta opinión voy a hablar de los paquetes [`lineno`](https://ctan.org/pkg/lineno), [`showkeys`](https://ctan.org/pkg/showkeys) y [`todonotes`](https://ctan.org/pkg/todonotes). Estos paquetes se encargan de los números de línea, las etiquetas y las notas al margen, respectivamente.

El paquete [`lineno`](https://ctan.org/pkg/lineno) hace una sola cosa, y la hace bien: le pone números de línea a tu documento. Esto es muy útil cuando estás escribiendo un borrador y quieres referirte a una línea en particular. Por ejemplo, si estás escribiendo un artículo con un coautor y quieres pedirle que revise una línea específica, puedes decirle "porfa revisa la línea 42" en lugar de "porfa revisa el segundo párrafo de la página 3".

Yo suelo cargarlo así:
```latex
\usepackage{xcolor} % para el color de los números de línea
\usepackage[pagewise,modulo,mathlines]{lineno}
\linenumbers
\renewcommand{\linenumberfont}{\normalfont\bfseries\scriptsize\color{cyan}}
```

Las opciones se explican solas: `pagewise` quiere decir que los números de línea vuelven a empezar desde 1 en cada página, `modulo` quiere decir que los números se imprimen cada 5 líneas, y `mathlines` quiere decir que también se numeran las líneas de las fórmulas que van en su propia línea. A veces incluyo la opción `switch` para que los números de línea queden de un lado o del otro dependiendo de si la página es par o impar, pero siempre del lado de afuera, lejos del lomo (útil para imprimir). Las opciones `left` y `right` obligan a que los números queden del lado izquierdo o derecho de la página, respectivamente, y la opción `switch*` se comporta parecido a `switch`, pero deja los números del lado del lomo. El comando `\linenumbers` activa los números de línea, y el comando `\renewcommand{\linenumberfont}{...}` cambia la fuente de los números. Yo suelo usar una fuente pequeña y de otro color para que estorben menos.

Por desgracia, este paquete no cambia su comportamiento dependiendo de si estás en modo `draft` o `final`, pero claro que LaTeX tiene una alternativa: el paquete [`ifdraft`](https://ctan.org/pkg/ifdraft). Este paquete te deja revisar si estás en modo `draft` o `final` y cambiar el comportamiento de tu documento según sea el caso. Por ejemplo, puedes usarlo para cargar `lineno` y quitar los números de línea si estás en modo `final` con el siguiente código:
```latex
\documentclass[final]{amsart}   % quita "final" para ver los números de línea

\usepackage[pagewise,modulo,mathlines]{lineno}
\usepackage{ifdraft}

% \ifoptionfinal{si se usa final}{si no se usa final}
\ifoptionfinal{}{\linenumbers}

% O si quieres los números de línea SOLO cuando se usa la opción draft:
% \ifoptiondraft{si se usa draft}{si no se usa draft}
%\ifoptiondraft{\linenumbers}{}

\begin{document}
% aquí va tu contenido
\end{document}
```
Por supuesto, el paquete [`ifdraft`](https://ctan.org/pkg/ifdraft) sirve para cambiar el comportamiento de cualquier paquete, no solo de `lineno`.

Ahora pasemos al paquete [`showkeys`](https://ctan.org/pkg/showkeys). Este paquete muestra en los márgenes las etiquetas de tus referencias. Esto es muy útil cuando estás escribiendo un borrador y quieres revisar si usaste la etiqueta correcta para una referencia. Por ejemplo, si tienes un teorema con la etiqueta `\label{thm:main}`, el paquete va a imprimir la etiqueta en el `pdf`, junto al teorema. Así, si quieres citar el teorema en otro lado, no tienes que ir al código: puedes sacar la etiqueta del `pdf`. Yo suelo cargarlo con:
```latex
\usepackage[notcite,notref,color]{showkeys}
%\definecolor{labelkey}{rgb}{0,0,1}   % para cambiar el color de las etiquetas, en este caso a azul
```
y las opciones son muy simples: `notcite` quiere decir que las etiquetas no se imprimen cuando usas el comando `\cite{...}`, y lo mismo para `notref` y el comando `\ref{...}` (así las etiquetas solo aparecen donde se crean, no donde se usan). La opción `color` imprime las etiquetas en un color distinto al del texto para que sean menos invasivas (por default es un tono de gris). En cuanto a las opciones `final`/`draft`, el comportamiento por default de este paquete es esconder las etiquetas si estás en modo `final`, y mostrarlas si estás en modo `draft` o si no usas ninguna opción. Por supuesto, puedes usar el paquete `ifdraft` para personalizar este comportamiento.

Para terminar esta entrada, quiero hablar de un workflow muy común: un coautor tuyo quiere agregar un comentario a tu borrador, así que agrega una línea como
```latex
\textcolor{red}{Un comentario en medio de tu texto que se va a imprimir en rojo para que lo leas y lo contestes.}
```
En principio, esto no tiene nada de malo, pero esta no sería una entrada llena de opiniones si no tuviera opiniones al respecto. Imagina que borras `\textcolor{red}`, pero se te olvida borrar el comentario. Ahora el comentario se pierde entre el contenido de tu artículo y encontrarlo va a ser un dolor de cabeza. O peor aún: se te olvida por completo borrarlo y mandas tu artículo con todo y comentario. Para evitar esto, te recomiendo usar el paquete [`todonotes`](https://ctan.org/pkg/todonotes). Este paquete te deja agregar notas en los márgenes de tu documento, que son fáciles de ver y fáciles de borrar.

Yo suelo cargarlo con:
```latex
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
```
La opción `colorinlistoftodos` quiere decir que las notas van a aparecer con su color en la lista de pendientes; `loadshadowlibrary` carga la biblioteca de `shadows`, para que las notas puedan tener una pequeña sombra que las hace más visibles; y `obeyFinal` quiere decir que las notas se esconden si estás en modo `final`. La segunda línea personaliza un poco las notas: `fancyline` les pone una flecha chula que las conecta con el texto, `bordercolor=gray` les pone el borde gris, `shadow` les pone la sombra y `size=\scriptsize` las imprime en una fuente más pequeña.

Una vez que lo cargaste, puedes agregar una nota al margen con el comando `\todo{...}`. Por ejemplo, si quieres agregar una nota que diga "Revisa esta prueba", puedes escribir:
```latex
\todo{Revisa esta prueba}
```
También puedes agregar una nota de un color específico con el comando `\todo[color=green]{...}`.

El comando `\listoftodos` agrega una lista de todas las notas en el lugar donde lo pongas. Esto es muy útil para tener un panorama de todas las notas de tu documento. Yo suelo ponerlo justo después del resumen. Si usas `amsart`, mejor escribe `\listoftodos\relax`; si no, el comando se come la primera letra del texto que sigue.

El paquete `todonotes` también tiene un comando `\missingfigure[<opciones>]{<texto>}` que te deja apartar el lugar de una figura que falta; luego cambias esa línea por el comando `\includegraphics{...}` o algo equivalente. Esto es muy útil cuando estás escribiendo un borrador y quieres agregar la figura después. El recuadro se imprime en el cuerpo de la página, donde va a ir la figura, así que es fácil de ver. Por ejemplo, si quieres apartar el lugar para la foto de un gato, puedes escribir:
```latex
\begin{figure}
\missingfigure[figwidth=0.5\textwidth]{Pendiente: la foto de un gato}
\caption{La foto de un gato}
\end{figure}
```
Ten cuidado con este comando: en modo `final` el recuadro se esconde, pero el pie de figura no, así que asegúrate de que no te falte ninguna figura antes de mandar tu artículo.

Debo confesar que yo uso muchísimo este paquete, y con algunas personalizaciones que les permiten a mis coautores agregar notas al margen con un solo comando, de manera que las notas de cada autor tienen un color distinto. Si quieres ver mi configuración, expande el primer bloque de aquí abajo; en el segundo está el preámbulo completo, dividido en archivos y listo para copiar. Voy a terminar la entrada aquí para que quede simple. En [la siguiente entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/) voy a hablar del paquete [`cleveref`](https://ctan.org/pkg/cleveref) y de cómo usar tus referencias de manera inteligente.

{% details Mi configuración de siempre para el paquete `todonotes` %}
```latex
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
\NewDocumentCommand{\authornote}{m m s m}{\IfBooleanTF{#3}%
    {\todo[inline, color=#2]{\textbf{#1:} #4}}%
    {\todo[color=#2]{\textbf{#1:} #4}}}
\NewDocumentCommand{\autA}{}{\authornote{Autor A}{blue!25}}
\NewDocumentCommand{\autB}{}{\authornote{Autor B}{red!25}}
\NewDocumentCommand{\autC}{}{\authornote{Autor C}{green!25}}
\NewDocumentCommand{\missingref}{O{?}}{\todo[color=gray!30]{Referencia (#1)}}
```
Ahora la explicación: las primeras dos líneas son las mismas de antes. El siguiente comando, `\authornote`, recibe cuatro argumentos: el nombre del autor, el color de la nota, un `*` opcional que indica si la nota va dentro del texto o no, y el texto de la nota. Las siguientes tres líneas definen tres comandos nuevos, `\autA`, `\autB` y `\autC`, que son atajos para `\authornote` con distintos nombres y colores. Ahora puedes usar `\autA{Esta es una nota del autor A}` para agregar una nota al margen que diga "Autor A: Esta es una nota del autor A" en azul, y lo mismo con `\autB` y `\autC`. También puedes usar `\autA*{Esta es una nota del autor A dentro del texto}` para agregar una nota más grande, dentro del texto, que diga "Autor A: Esta es una nota del autor A dentro del texto" en azul (y, por supuesto, lo mismo con `\autB*` y `\autC*`).

Yo suelo cambiar `autA` y `Autor A` por los nombres reales de los autores (pero recuerda que los nombres de los comandos en LaTeX no pueden tener números), así que en lugar de `\NewDocumentCommand{\autA}{}{\authornote{Autor A}{blue!25}}` suelo escribir:
```latex
\NewDocumentCommand{\tero}{}{\authornote{Tero}{blue!25}}
```
y puedo usar los comandos `\tero` y `\tero*` para agregar notas mías al margen y dentro del texto.

La última línea define un comando nuevo, `\missingref`, con un argumento opcional `<Arg>`, que agrega una nota al margen que dice "Referencia (`<Arg>`)" con fondo gris. Puedes usar este comando para marcar las referencias que faltan en tu documento. Es útil cuando sabes que la referencia existe, pero no quieres perder el hilo de lo que estás escribiendo por ponerte a buscarla y agregarla. Por ejemplo, yo uso muchísimo `\missingref[ARP]` para marcar que tengo que agregar una referencia al libro *Abstract Regular Polytopes*, pero no quiero darme el gusto de ponerme a leer el ARP para encontrarla.
{% enddetails %}

{% details El preámbulo completo, dividido en archivos %}
Así queda todo en la [estructura de carpetas de la entrada anterior](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/). Como dije ahí, yo pongo los paquetes directo en el archivo principal, `riemannHypothesis.tex`, en lugar de usar `src/authPkg.tex`. Los comandos del bloque anterior (`\authornote`, `\tero`, `\missingref`...) van en `src/authCmd.tex`, y tus ambientes de teoremas van en `src/authThm.tex`. Entonces tu archivo principal queda así:
```latex
% Cambia "draft" por "final" para esconder los números de línea, las etiquetas y las notas
\documentclass[12pt,draft]{amsart}

% Matemáticas
\usepackage{amssymb,mathtools} % amsart ya carga amsmath y amsthm

\usepackage{xcolor}
\usepackage{ifdraft}

% Imágenes
\usepackage{graphicx} % agrega la opción "final" para ver las imágenes en modo draft
\graphicspath{ {img/} }

% Números de línea
\usepackage[pagewise,modulo,mathlines]{lineno}
\renewcommand{\linenumberfont}{\normalfont\bfseries\scriptsize\color{cyan}}
\ifoptionfinal{}{\linenumbers}

% Etiquetas
\usepackage[notcite,notref,color]{showkeys}

% Notas
\usepackage[colorinlistoftodos,loadshadowlibrary,obeyFinal]{todonotes}
\setuptodonotes{fancyline, bordercolor=gray, shadow, size=\scriptsize}
\makeatletter
\providecommand\@dotsep{5} % amsart lo necesita para \listoftodos en versiones viejas de LaTeX
\makeatother

\input{src/authCmd.tex} % comandos
\input{src/authThm.tex} % ambientes de teoremas

\begin{document}
% aquí van tu título y tu resumen
\listoftodos\relax

\input{src/intro.tex}
\input{src/preliminaries.tex}
\input{src/historyRH.tex}
\input{src/proofRH.tex}
\end{document}
```
{% enddetails %}
