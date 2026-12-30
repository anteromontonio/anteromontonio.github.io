---
layout: post
title: "Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos"
date: 2026-12-27
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: es-mx
giscus_comments: true
last_updated: 2026-12-27
---

You can read the English version of this post [here](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-1/).

Muchos matemáticos que conozco escriben en LaTeX de una manera muy ingenua y directa, tal como escribirían sus notas a mano. Aunque no tengo nada en contra de eso, creo que escribir en LaTeX es una tarea intrínsecamente distinta.

Si has trabajado conmigo haciendo matemáticas, sobre todo escribiendo en LaTeX, sabes que tengo opiniones muy tercas sobre cómo se debe escribir el código. Hacerlo de cierta manera no solo me da tranquilidad: de verdad creo que mejora bastante nuestra productividad. Por eso decidí escribir una entrada con una guía, llena de opiniones, para escribir artículos en LaTeX, y aquí estamos.

**Aclaración**: si eres coautor mío, o incluso mi amigo, y algo de lo que digo se siente personal, te pido una disculpa de antemano. No es mi intención criticar. Sé que muchas de estas cosas nos importan más a los ñoños de LaTeX como yo, y lo que intento es hacerte la vida más fácil compartiendo algunas herramientas útiles. Dicho esto, esta entrada es un conjunto de opiniones, y eso significa, por supuesto, que no tienes que estar de acuerdo con todas. Pero creo que si sigues mis prácticas (o al menos las que te hagan sentido), tu vida va a mejorar.

Al final, esto quedó más largo de lo que esperaba, así que lo dividí en varias entradas. En esta primera voy a hablar de algunas ideas básicas sobre cómo escribir código y sobre la estructura de archivos de tu proyecto. Las entradas son estas:

- [Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/) (ya estás aquí)
- [Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/)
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

## Opinión 0: Escribe código amigable.

Esta es muy simple: siempre que escribas en LaTeX, escribe código que sea fácil de leer para todos. Algunas buenas prácticas son las siguientes:

**Escribe una oración por línea**. En LaTeX, un salto de línea no empieza un párrafo nuevo, a menos que haya una línea vacía de por medio. Así, un código como
``` latex
Esta es mi primerísima oración.
Esta es otra oración que explica un poco más la primera.
Aquí sigo hablando de la misma idea;
sería un desastre si esto se volviera un párrafo nuevo.
```
se ve justo como esperarías:

Esta es mi primerísima oración. Esta es otra oración que explica un poco más la primera. Aquí sigo hablando de la misma idea; sería un desastre si esto se volviera un párrafo nuevo.

**Escribe las tablas y las imágenes en archivos separados**. Sí, ya sabemos que eres muy bueno usando `tikz`, pero, la verdad, preferimos ver el resultado final en el `pdf` que las 200 líneas de código que escribiste para hacerlo. Así que crea tu imagen en un archivo separado y usa `\input` tal como usarías `\includegraphics` si fuera un archivo de imagen. Lo mismo aplica para las tablas: todo lo que va entre `\begin{tabular}` y `\end{tabular}` (incluidas esas dos líneas) debería estar en un archivo separado, de modo que el código de tu tabla en los archivos que sí leemos se vea así:
``` latex
\begin{table}
\centering
\input{miTabla.tex}
\caption{Esta es mi tabla}
\end{table}
```

**Usa código de LaTeX correcto y actualizado**. En este [documento muy corto](https://mirror.kumi.systems/ctan/info/l2tabu/english/l2tabuen.pdf) (en inglés) hay una lista de comandos y paquetes obsoletos de LaTeX, pero voy a repasar algunos muy comunes:
- Nunca, y repito, **nunca** uses `$$` para poner fórmulas en su propia línea; usa siempre `\[` y `\]` o el ambiente `equation`.
- No uses `\def` para definir comandos; usa `\newcommand` o, mejor aún, `\NewDocumentCommand` (en [la documentación oficial](https://www.latex-project.org/publications/2021-JAW-TUB-tb130wright-newdoccmd.pdf) hay una comparación y una explicación de las diferencias, y en [este documento](https://texdoc.org/serve/usrguide/0), un tutorial de cómo usarlo).
- Deja de usar `{\bf Texto en negritas}` o `{\it Texto en itálicas}`, y mejor usa `\textbf{Texto en negritas}` y `\textit{Texto en itálicas}`.
- Carga siempre los paquetes de la AMS: [`amsmath`](https://ctan.org/pkg/amsmath) para las ecuaciones, [`amssymb`](https://ctan.org/pkg/amsfonts) para los símbolos y [`amsthm`](https://ctan.org/pkg/amsthm) para los teoremas. Agrega también [`mathtools`](https://ctan.org/pkg/mathtools), que extiende `amsmath` (y lo carga por ti).
- Usa el paquete `booktabs` para tus tablas; quedan más chulas (aquí [la documentación](https://ctan.org/pkg/booktabs?lang=en)).

## Opinión 1: Carpetas y estructura de archivos.

Escribir un artículo en un solo archivo es un desastre, sobre todo si usas algo como Dropbox (más sobre esto en [mi entrada sobre git](https://anteromontonio.github.io/blog/2026/git-para-matematicos/)). Dividir tu código en varios archivos te da más control, y hace que sea mucho más fácil encontrar errores y hacer cambios rápidamente.

**Elige un identificador *descriptivo* para tu artículo**. Evita usar `paper`, `paper 2` o `draftWithEdos`. Para esta entrada voy a usar `riemannHypothesis` como identificador del artículo. Así puedes identificar tu proyecto entre tus archivos, y tus coautores pueden hacer lo mismo entre los suyos.

**Crea una carpeta que se llame como el identificador**. Lo ideal es que sea un repositorio de git (más sobre esto en [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/)), pero por lo menos debería ser el lugar donde encuentras todo lo relacionado con tu artículo, desde el código de LaTeX hasta los reportes de los réferis y la versión final del artículo.

**Crea un archivo `.tex` principal**. Este es el archivo que vas a compilar con LaTeX. Yo suelo ponerle el identificador como nombre, así que en este caso será `riemannHypothesis.tex`. Cuando lo compiles, vas a obtener `riemannHypothesis.pdf`. *Este debería ser el único archivo `.tex` en el primer nivel de la carpeta de tu proyecto*.

**Crea carpetas auxiliares**. Esto es cuestión de gustos, pero yo suelo tener tres carpetas:

- `src`: todos los demás archivos de LaTeX que vas a usar y que no son el archivo principal.
- `img`: las figuras.
- `diff`: los archivos de LaTeXDiff (más sobre esto en [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/)).

A veces junto las carpetas `src` e `img`, sobre todo si sé que no voy a tener muchas figuras.

Ahora que ya tienes las carpetas, vamos a llenarlas. En la carpeta principal pones todo lo que está relacionado con el artículo pero no es parte de él: reportes de los réferis, cartas de presentación, referencias relevantes (no el archivo `bib`, sino los `pdf` de artículos previos sobre el tema) y cualquier otra cosa que quieras tener a la mano. La carpeta `img` se explica sola: ahí van todos los archivos que usas para producir imágenes (`tex`, `png`, `pdf`, `svg`...).

Si usas el paquete [`graphicx`](https://ctan.org/pkg/graphicx) para tus imágenes, puedes usar el comando `\graphicspath` para decirle a LaTeX que las busque en la carpeta `img`:
``` latex
\usepackage{graphicx}
\graphicspath{ {img/} }
```
Así puedes escribir `\includegraphics{zetaPlot}` en lugar de `\includegraphics{img/zetaPlot}`, y si algún día le cambias el nombre a la carpeta, solo tienes que cambiar una línea. Ten en cuenta que esto solo funciona con `\includegraphics`: si tienes el código de una imagen en un archivo separado, todavía tienes que escribir la ruta completa, como en `\input{img/criticalStrip.tex}`.

De la carpeta `diff` voy a hablar en [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/), así que vamos a concentrarnos en lo que va en `src`.

En pocas palabras, son todos los archivos que `riemannHypothesis.tex` va a incluir. Yo suelo tener los siguientes:

**Un archivo por cada sección del artículo**. Sí, un archivo por sección. Se supone que estos archivos no deben ser larguísimos, así que quítate de la cabeza la idea de escribir todo el artículo en un solo archivo. Evita ponerles nombres como `section1.tex` o `firstSection.tex`, y mejor usa nombres descriptivos: `intro.tex`, `preliminaries.tex`, `historyRH.tex`, `proofRH.tex`. Así, cada vez que necesites hacerle un cambio al artículo, puedes encontrar rápidamente el archivo que tienes que editar.

**Archivos para el preámbulo**. En principio, podrías crear tu propio `MyPaper.sty` con tu preámbulo de siempre y luego cargarlo como paquete, pero de verdad te recomiendo que no lo hagas. Lo más probable es que en algún momento mandes tu artículo a una revista, y es buena idea tener flexibilidad en lo que cargas en el preámbulo. Yo suelo dividirlo en tres partes:

- Un archivo `authPkg.tex` con los paquetes que usas normalmente. Deberías mantener este archivo lo más corto posible. Sí, ya sé que es tentador cargar un montón de paquetes, pero va a ser un dolor de cabeza si la revista a la que mandas el artículo no acepta algunos de ellos. Dicho esto, yo normalmente no uso este archivo: más bien pongo su contenido directo en el archivo principal, `riemannHypothesis.tex`.
- Un archivo `authCmd.tex` con los comandos que usas normalmente. Aquí pones todas las líneas de la forma `\newcommand{}{}` o, más bien, `\NewDocumentCommand{}{}{}`. **Recuerda: nunca debes usar** `\def` **para esto**. Si defines ambientes nuevos o personalizas tu escritura de alguna manera, este es el lugar para hacerlo.
- Un archivo `authThm.tex` con tus ambientes de teoremas. Este es muy específico para matemáticos. Algunas revistas definen sus propios ambientes para teoremas, lemas, etc., y no son necesariamente los que ofrece el paquete `amsthm`. Por eso suelo guardar lo que yo defino en un archivo separado; así, si hace falta, basta con comentar la línea que carga ese archivo.

Este último punto muestra por qué es buena idea usar varios archivos. Si tu documento `riemannHypothesis.tex` contiene un preámbulo sencillo y muchas líneas con `\input{}` para incluir otros archivos, es muy fácil reorganizar, comentar o descomentar líneas y, por lo tanto, adaptar tu artículo a distintos propósitos.

Al final, tu estructura de archivos debería verse así:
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
    └── %En la cuarta entrada hablo de esto
```

Ahora, una reacción válida a todo esto sería "qué desmadre, eso es completamente innecesario", y hasta cierto punto estoy de acuerdo. Definitivamente no necesitas hacer todo esto, pero créeme: una vez que te acostumbras, es mucho más fácil moverte por tu artículo.

Si tú (como yo) tienes un coautor que se opone a tener muchos archivos, te tengo una solución: usa `latexpand` (aquí [la documentación](https://www.ctan.org/pkg/latexpand?lang=en)). Es una herramienta de línea de comandos que toma un archivo `.tex` principal y expande todos los `\input{}` en un solo archivo. Es muy fácil de usar, y muy útil si quieres mandarle tu artículo a un coautor terco o, más importante aún, a una revista que no acepta varios archivos. Lo más probable es que ya la tengas instalada en tu sistema, y además tiene la ventaja de que quita todos los comentarios vergonzosos que tengas en tu código.

Voy a terminar aquí porque quiero que esto sea corto y simple, pero en [la siguiente entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/) voy a hablar de algunos paquetes útiles que te van a hacer la vida más fácil.
