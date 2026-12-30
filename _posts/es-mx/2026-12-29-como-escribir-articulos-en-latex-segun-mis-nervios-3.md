---
layout: post
title: "Cómo escribir artículos en LaTeX, según mis nervios 3: Referencias inteligentes"
date: 2026-12-29
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: es-mx
giscus_comments: true
last_updated: 2026-12-29
---

You can read the English version of this post [here](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-3/).

{% details Introducción y lista de entradas (sáltatela si vienes de la entrada anterior) %}
Muchos matemáticos que conozco escriben en LaTeX de una manera muy ingenua y directa, tal como escribirían sus notas a mano. Aunque no tengo nada en contra de eso, creo que escribir en LaTeX es una tarea intrínsecamente distinta.

Si has trabajado conmigo haciendo matemáticas, sobre todo escribiendo en LaTeX, sabes que tengo opiniones muy tercas sobre cómo se debe escribir el código. Hacerlo de cierta manera no solo me da tranquilidad: de verdad creo que mejora bastante nuestra productividad. Por eso decidí escribir una entrada con una guía, llena de opiniones, para escribir artículos en LaTeX, y aquí estamos.

**Aclaración**: si eres coautor mío, o incluso mi amigo, y algo de lo que digo se siente personal, te pido una disculpa de antemano. No es mi intención criticar. Sé que muchas de estas cosas nos importan más a los ñoños de LaTeX como yo, y lo que intento es hacerte la vida más fácil compartiendo algunas herramientas útiles. Dicho esto, esta entrada es un conjunto de opiniones, y eso significa, por supuesto, que no tienes que estar de acuerdo con todas. Pero creo que si sigues mis prácticas (o al menos las que te hagan sentido), tu vida va a mejorar.

Al final, esto quedó más largo de lo que esperaba, así que lo dividí en varias entradas. Las entradas son estas:

- [Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/)
- [Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/)
- [Cómo escribir artículos en LaTeX, según mis nervios 3: Referencias inteligentes](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/) (ya estás aquí)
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

En esta tercera entrada voy a hablar de cómo usar tus referencias de manera inteligente, con `hyperref`, BibTeX y `cleveref`.

## Opinión 4: Usa tus referencias de manera inteligente

Espero que, si estás leyendo esta entrada, ya uses el paquete [`hyperref`](https://ctan.org/pkg/hyperref) para que se les pueda dar clic a tus referencias. Si no, porfa empieza ya: te cambia la vida. Hoy en día leemos casi todo en una pantalla, y este paquete hace que sea mucho más fácil navegar por tu artículo. Dicho esto, solo tengo un par de consejos sobre cómo usarlo:
- **Cárgalo al final, o casi al final**. El paquete `hyperref` redefine muchos comandos, así que es importante cargarlo después de todos los demás paquetes. La única excepción que conozco es [`cleveref`](https://ctan.org/pkg/cleveref), un paquete muy chulo del que voy a hablar [más adelante](#opinión-5-usa-cleveref-para-citar-cosas-de-manera-inteligente). Si usas `cleveref`, cárgalo después de `hyperref`.
- **Haz que se vea guapo**. Si estás preparando un artículo, a lo mejor esto no es tan relevante, porque la revista se va a encargar de casi todo el estilo del manuscrito. Pero si tu `pdf` va a ser la forma final de tu documento (por ejemplo, si estás escribiendo una tesis o vas a subir un preprint a arXiv), quizá quieras cambiar la configuración por default de `hyperref`: en mi opinión (recuerda, esta es una guía llena de opiniones), los colores por default son horribles. Esto se hace con el comando `\hypersetup`. Yo uso la siguiente configuración:
```latex
\usepackage{hyperref}
\hypersetup{
  hidelinks,
  colorlinks  = true,    % Colorea los links en lugar de ponerles cajas feas
  urlcolor    = blue,    % Color de los links externos
  linkcolor   = blue,    % Color de los links internos
  citecolor   = blue,    % Color de las citas
  pdfauthor   = { },     %
  pdfsubject  = { },     % Metadatos del archivo PDF
  pdftitle    = { },     %
}
```

Una segunda opinión muy terca sobre el tema es que nunca deberías escribir tus referencias a mano. Muchos de mis colegas simplemente copian y pegan las referencias de un artículo anterior sobre el tema y las limpian al final. Eso quiere decir que si algo estuvo mal una vez, se queda mal para siempre. A estas alturas deberías usar [`bibtex`](https://ctan.org/pkg/bibtex) o [`biblatex`](https://ctan.org/pkg/biblatex) para manejar tus referencias. Esta entrada no pretende ser un tutorial de cómo usarlos; puedes encontrar tutoriales buenísimos en línea (por ejemplo, el [tutorial de BibTeX de Overleaf](https://www.overleaf.com/learn/latex/Bibliography_management_with_bibtex) para una introducción concreta, [The Not So Short Introduction to LaTeX](https://tobi.oetiker.ch/lshort/lshort.pdf) (capítulo 4) para algo más completo y detallado o, si lees esloveno, [mis notas](https://anteromontonio.github.io/MatTehUcbenik/latexliteratura)). Lo que sí voy a hacer es explicar la idea general, pero antes déjame aclarar algunos conceptos. La palabra "BibTeX" se usa para referirse a tres cosas distintas, que mucha gente confunde:
  1. El formato de archivo `.bib`, que se usa para guardar las referencias. A esto le voy a decir *el formato*.
  2. El programa `bibtex`, que se usa para procesar la bibliografía. A esto le voy a decir *el backend*.
  3. Los comandos que usas en tus archivos `tex` para citar, para imprimir la lista de referencias y para personalizar cómo se ven. A esto le voy a decir *el frontend*.

Primero lo fácil, aunque también es lo que más trabajo requiere de ti como autor: *el formato*. El archivo `.bib` es un archivo de texto plano donde escribes todas tus referencias, y es el único archivo que tienes que cambiar si quieres agregar, quitar o modificar alguna. Piensa en él como una base de datos. Normalmente no tienes que llenar la base de datos a mano, sino copiar la información de fuentes confiables. En matemáticas, la fuente más común es [MathSciNet](https://mathscinet.ams.org/mathscinet), que es una base de datos de publicaciones matemáticas. Puedes buscar el artículo que quieres citar y copiar la referencia en formato BibTeX. Si no tienes acceso a MathSciNet, puedes usar sus herramientas gratuitas: [MRLookup](https://mathscinet.ams.org/mathscinet/freetools/mrlookup), donde puedes buscar en la base de datos y obtener la entrada `.bib`, o [MRef](https://mathscinet.ams.org/mathscinet/freetools/mref), donde puedes pegar una referencia copiada de otro artículo y la herramienta la busca en la base de datos.

{% details Así se ve una entrada típica %}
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

La mayoría de las revistas también ofrecen esta información gratis en la página de cada artículo. Ahora, si trabajas en mi área de investigación (simetrías de politopos abstractos y objetos relacionados), échale un ojo a mi nuevo proyecto [polyBib](https://anteromontonio.github.io/polyBib/), que es una base de datos de referencias de esta área, y es gratis. Puedes buscar un artículo y obtener la entrada de BibTeX, o puedes explorar las referencias por tema. Voy a seguir agregando referencias a esta base de datos, así que si trabajas en esta área, porfa considera usarla (o mejor aún, ¡contribuye!).

Ya dije que esto no era un tutorial de cómo usar BibTeX, así que voy a cerrar el tema del formato con una recomendación: [JabRef](https://www.jabref.org/) es un programa gratuito y de código abierto para manejar tu bibliografía. Tu archivo sigue siendo un archivo de texto plano, pero el programa te lo presenta como una base de datos, y se ve muy bien.

Ahora, *el backend*. Aquí voy a ser muy breve: hay principalmente dos programas que procesan tu archivo `bib` y generan la bibliografía, `bibtex` (el abuelo de todos) y [`biber`](https://ctan.org/pkg/biber) (el nuevo galán de la colonia). Yo recomiendo usar `biber`: es más poderoso y es el backend por default de `biblatex`. La única razón para usar `bibtex` es que te obliguen a usar la plantilla de una revista que no sea compatible con `biber`.

Por último, *el frontend*. Esto es lo que escribes en tu archivo `tex`, y se encarga de cómo se ven la lista de referencias y las citas en tu documento. El abuelo de todos ni siquiera es un paquete: los comandos `\bibliographystyle` y `\bibliography` ya vienen con LaTeX. Hay por lo menos dos paquetes que los mejoran: [`natbib`](https://ctan.org/pkg/natbib), que extiende esos comandos y sigue usando `bibtex` como backend, y [`biblatex`](https://ctan.org/pkg/biblatex), que los reemplaza por completo. Yo uso `biblatex` porque es muy poderoso y flexible, y cubre perfectamente lo que necesita un artículo de matemáticas, o incluso una tesis. Sé que en otras disciplinas, sobre todo en las que citan por autor y año, `natbib` es muy popular.

Ahora, mi configuración personal: tengo un archivo `bib` muy grande (unas 300 entradas) que mantengo con [JabRef](https://www.jabref.org/). Lo copio en mi carpeta `src` y lo cargo en mi archivo `tex` con el paquete `biblatex` y el backend `biber`. Cuando termino el primer borrador, le pido a JabRef que genere un archivo `.bib` solo con las referencias que cité en mi artículo, y trabajo con ese archivo hasta que el artículo está terminado. Así no tengo que preocuparme por las referencias que no estoy usando, y el archivo `.bib` es mucho más pequeño. Es común que agregue referencias nuevas durante el proceso de revisión, y siempre tengo que acordarme de agregarlas también al archivo `.bib` principal. Dicho esto, en el siguiente bloque te muestro mi configuración personal de BibLaTeX:

{% details Mi configuración personal de BibLaTeX %}
```latex
%En el preámbulo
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
\addbibresource{src/bib.bib} %este es mi archivo principal, bib.bib; cambia el nombre por el tuyo

% ... el artículo ... %
%y luego, cuando quiero imprimir la lista de referencias:
\printbibliography
```
{% enddetails %}

Ahora, debo advertirte que algunas revistas no aceptan `biblatex`. Durante mucho tiempo, arXiv ni siquiera procesaba archivos `.bib`, pero [ahora ya lo hace](https://info.arxiv.org/help/submit_tex.html), también si usas `biblatex`. En cualquier caso, en mi experiencia, darle la vuelta al problema es mucho más fácil cuando tus referencias ya están en formato BibTeX. Voy a hablar de esto en [la entrada sobre cómo empaquetar tu artículo](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/).

Si llegaste hasta aquí y ya tienes `hyperref` y BibTeX en tu workflow, con eso me doy por bien servido. Pero ahora voy a pasar a una de las principales motivaciones para escribir estas entradas: el paquete [`cleveref`](https://ctan.org/pkg/cleveref).

## Opinión 5: Usa cleveref para citar cosas de manera inteligente

Déjame empezar por el problema que resuelve [`cleveref`](https://ctan.org/pkg/cleveref). Digamos que tenemos una proposición, la Proposición 3.1, con la etiqueta `\label{prop:RHZeros}`. Cuando queremos citarla en el texto, escribimos `Proposición~\ref{prop:RHZeros}` (fíjate en el `~`, que sirve para poner un espacio que no se rompe al final del renglón). Luego, cuando terminamos el borrador, decidimos que esta proposición merece ser un teorema, así que cambiamos la declaración a `\begin{theorem}\label{prop:RHZeros}`. Cuando compilamos el documento, la referencia en el texto sigue diciendo "Proposición 3.1" en lugar de "Teorema 3.1". Esto es un problema, porque tenemos que recorrer todo el texto y cambiar todas las referencias a mano, y eso es tedioso y muy fácil de hacer mal.

El paquete `cleveref` resuelve este problema: detecta automáticamente el tipo de la referencia y lo escribe en el texto. En nuestro ejemplo, escribiríamos `\cref{prop:RHZeros}` y el resultado sería "Proposición 3.1" o "Teorema 3.1", dependiendo de cómo lo hayamos declarado. Esto está muy chulo, y nos ahorra mucho tiempo y muchos dolores de cabeza.

Sin embargo, el paquete es delicado, y si no lo usas con cuidado puede causar más dolores de cabeza de los que quita, así que te voy a llevar paso a paso por una configuración que me ha funcionado durante años.

Primero, **el orden importa**: como dije antes, `cleveref` se debe cargar después de `hyperref`, y también después de todos los demás paquetes que definen ambientes nuevos. Esto es porque `cleveref` necesita conocer todos los ambientes para poder citarlos correctamente. En particular, debe ir después de `amsthm` y de `ntheorem` (si lo usas), pero también después de `graphicx` y de cualquier paquete que tenga que ver con tablas (¡sí! ¡`cleveref` también funciona con imágenes y tablas!). También hay que cargar `cleveref` después de `babel`, porque reconoce el idioma y traduce los nombres de los ambientes. Para que esto funcione, el idioma tiene que ser una opción de la clase del documento, como en el ejemplo de abajo: escribir solo `\usepackage[spanish]{babel}` no es suficiente. En mi configuración personal, `cleveref` suele ser el último paquete que cargo.

Ahora, algo que es muy fácil pasar por alto: **todas las definiciones de tus teoremas deben ir después de `cleveref`**. En una configuración supersimplificada, queda así:

```latex
\documentclass[spanish]{article}
\usepackage{babel} % toma el idioma de la clase del documento
\usepackage{amsmath}
\usepackage{amsthm}
\usepackage{hyperref}
\usepackage{cleveref}

% las definiciones de los teoremas van después de cleveref
\newtheorem{theorem}{Teorema}[section]
\newtheorem{lemma}[theorem]{Lema}
\newtheorem{claim}{Afirmación}
```

Ahora, no es raro que `cleveref` no sepa el nombre de un ambiente, o que solo se sepa la mitad. Por ejemplo, para las afirmaciones que definimos arriba adivina "afirmación", pero no el plural, así que una referencia a dos afirmaciones imprime `??`. El comando `\crefname` te deja definir los nombres de los ambientes. Esto también es muy útil porque las traducciones al español son horribles (perdón, españoletes, pero nadie le dice "Cuadro" a una tabla). El comando se usa así:
```latex
\crefname{claim}{afirmación}{afirmaciones}
\Crefname{claim}{Afirmación}{Afirmaciones}
```
Estos dos comandos funcionan igual: el primer argumento (`claim` en nuestro ejemplo) es el nombre del ambiente, el segundo es la forma en singular y el tercero es la forma en plural, porque ¡sí! puedes usar `\cref{claim:A,claim:B}` y el resultado va a ser "afirmaciones 1 y 2" en lugar de "afirmación 1 y afirmación 2". La diferencia es que `\crefname` define los nombres que usa `\cref`, en minúsculas, y `\Crefname` define los nombres que usa `\Cref`, que empiezan con mayúscula (por ejemplo, para el principio de una oración).

Una advertencia antes de mostrarte mi configuración: si tus lemas y proposiciones comparten el contador con tus teoremas (eso es lo que hace `[theorem]` en `\newtheorem{lemma}[theorem]{Lema}`), las versiones recientes de LaTeX hacen que `cleveref` les diga "Teorema" a todos. A mí me pasó con TeX Live 2026, mientras que 2023 funciona bien, y [arXiv también lo advierte](https://info.arxiv.org/help/faq/texlive.html). Las líneas con `\AddToHook` del bloque de abajo resuelven esto: cada vez que empieza un `lemma`, `\crefalias{theorem}{lemma}` le dice a `cleveref` que, dentro de ese ambiente, todo lo que use el contador `theorem` es un lema.

{% details Mi configuración mínima de cleveref %}
```latex
%En el preámbulo de riemannHypothesis.tex
% ... todos tus demás paquetes ... %
\usepackage{hyperref}
% capitalise: "Teorema 3.1" en lugar de "teorema 3.1"
% noabbrev:   "Figura 1" en lugar de "Fig. 1"
% nameinlink: el link incluye el nombre, no solo el número
\usepackage[capitalise,noabbrev,nameinlink]{cleveref}
\input{src/authThm.tex} % ambientes de teoremas, siempre después de cleveref
```

```latex
%En src/authThm.tex
\theoremstyle{plain}
\newtheorem{theorem}{Teorema}[section]
\newtheorem{lemma}[theorem]{Lema}
\newtheorem{proposition}[theorem]{Proposición}
\newtheorem{corollary}[theorem]{Corolario}
\newtheorem{conjecture}{Conjetura}

\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definición}
\newtheorem{example}[theorem]{Ejemplo}

\theoremstyle{remark}
\newtheorem{remark}[theorem]{Observación}

% Estos ambientes comparten el contador de theorem. Sin estas líneas, las
% versiones recientes de LaTeX les dicen "Teorema" a todos cuando usas \cref
\AddToHook{env/lemma/begin}{\crefalias{theorem}{lemma}}
\AddToHook{env/proposition/begin}{\crefalias{theorem}{proposition}}
\AddToHook{env/corollary/begin}{\crefalias{theorem}{corollary}}
\AddToHook{env/definition/begin}{\crefalias{theorem}{definition}}
\AddToHook{env/example/begin}{\crefalias{theorem}{example}}
\AddToHook{env/remark/begin}{\crefalias{theorem}{remark}}

% cleveref no se sabe el plural de este: {ambiente}{singular}{plural}
\Crefname{conjecture}{Conjetura}{Conjeturas}
% Porque nadie le dice "Cuadro" a una tabla
\Crefname{table}{Tabla}{Tablas}
```

```latex
%En el texto
\cref{prop:RHZeros}               % Proposición 3.1
\cref{prop:RHZeros,lem:RHPrimes}  % Proposición 3.1 y Lema 3.2
```
{% enddetails %}

Para terminar, quiero hablar de la última cosa que uso de `cleveref`: la opción `poorman`. La idea es muy simple: puede que no acepten `cleveref` en todos lados, así que la opción `poorman` crea un script de `sed` que te deja procesar tu archivo y crear una versión que funciona como si nunca hubieras usado `cleveref`. Es decir, reemplaza cada `\cref` por el comando `\ref` correspondiente y agrega la palabra justo antes. Por ejemplo, si tienes `\cref{prop:RHZeros}` en tu texto, después de procesar tu archivo con el script vas a tener el equivalente de `Proposición~\ref{prop:RHZeros}`.

Ahora, el script de `poorman` se puede convertir en uno de esos dolores de cabeza, así que si no lo necesitas, no lo uses. Si sí lo necesitas, se hace así:

1. Haz esto solo cuando estés listo para mandar tu artículo a algún lado, cuando ya esté todo escrito.
2. Compila tu artículo un par de veces para que se creen los archivos auxiliares necesarios.
3. Agrega la opción `poorman` a las opciones que ya tienes: `\usepackage[capitalise,noabbrev,nameinlink,poorman]{cleveref}`. Escribe todo en una sola línea; si no, el script no va a quitar `cleveref` de tu archivo.
4. Comenta la línea que carga `hyperref` y todo el bloque de `\hypersetup`. Por alguna razón que no entiendo, si `hyperref` está cargado el script queda incompleto: le faltan justo las líneas que reemplazan `\cref`.
5. Compila otra vez. Si tu archivo principal es `riemannHypothesis.tex`, esto crea un archivo llamado `riemannHypothesis.sed` en la misma carpeta. Si usas otros comandos de `hyperref`, como `\href`, vas a ver algunos errores, pero el script se crea de todos modos.
6. Quita la opción `poorman`, para que el script no se sobrescriba, y descomenta `hyperref` y `\hypersetup`.
7. Procesa cada uno de tus archivos con el script. Por ejemplo, para el archivo `historyRH.tex` puedes correr el siguiente comando en tu terminal (el `grep` del final borra las líneas con `\AddToHook` de la configuración de arriba, porque el script no conoce `\crefalias`):
```bash
sed -f riemannHypothesis.sed src/historyRH.tex | grep -v crefalias > src/historyRH_nocleveref.tex
```

Vas a terminar con un montón de archivos con `_nocleveref` en el nombre que puedes mandar a la revista. Claro que esto suena a trabajo innecesario. Es más inteligente usar primero `latexpand` (como expliqué en [la primera entrada de esta serie](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/)) para crear un solo archivo con todo el contenido de tu artículo, y luego correr el script en ese archivo:
```bash
latexpand riemannHypothesis.tex > riemannHypothesis_full.tex
sed -f riemannHypothesis.sed riemannHypothesis_full.tex | grep -v crefalias > riemannHypothesis_nocleveref.tex
```
Así vas a tener un solo archivo para mandar y no vas a tener que preocuparte por varios archivos. En [la quinta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/) hay un script que hace todo esto por ti.

Fíjate que este método no es destructivo: obtienes archivos nuevos sin `cleveref`, pero tu código original se queda igualito, con todo y `cleveref`. En mi opinión, así deberías trabajar siempre, no solo con `poorman`: nunca destruyas el código que usas para generar archivos nuevos.

Este es el final de la tercera entrada de esta serie. Como en la anterior, aquí abajo te dejo un bloque con la configuración del proyecto `riemannHypothesis` una vez que ponemos en práctica todo lo de esta entrada.

{% details El preámbulo completo, ahora con referencias %}
Este es el archivo principal de [la entrada anterior](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/), `riemannHypothesis.tex`, con los tres paquetes nuevos: `biblatex`, `hyperref` y `cleveref`, en ese orden. Tus referencias van en `src/riemannHypothesis.bib`, los ambientes de teoremas del bloque de `cleveref` de arriba van en `src/authThm.tex`, y `src/authCmd.tex` se queda igual.
```latex
% Cambia "draft" por "final" para esconder los números de línea, las etiquetas y las notas
\documentclass[12pt,draft,spanish]{amsart}

% Idioma
\usepackage[es-tabla]{babel} % toma el idioma de la clase; es-tabla cambia "Cuadro" por "Tabla"
\usepackage{csquotes} % biblatex lo recomienda si usas babel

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

% Bibliografía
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

% Links: casi al final
\usepackage{hyperref} % agrega la opción "final" para tener links en modo draft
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

% Referencias inteligentes: siempre después de hyperref
\usepackage[capitalise,noabbrev,nameinlink]{cleveref}

\input{src/authCmd.tex} % comandos
\input{src/authThm.tex} % ambientes de teoremas, siempre después de cleveref

\begin{document}
% aquí van tu título y tu resumen
\listoftodos\relax

\input{src/intro.tex}
\input{src/preliminaries.tex}
\input{src/historyRH.tex}
\input{src/proofRH.tex}

\printbibliography
\end{document}
```
{% enddetails %}
