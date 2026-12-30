---
layout: post
title: "Cómo escribir artículos en LaTeX, según mis nervios 4: Control de versiones y LaTeXDiff"
date: 2026-12-30
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: es-mx
giscus_comments: true
pretty_table: true
last_updated: 2026-12-30
---

You can read the English version of this post [here](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-4/).

{% details Introducción y lista de entradas (sáltatela si vienes de la entrada anterior) %}
Muchos matemáticos que conozco escriben en LaTeX de una manera muy ingenua y directa, tal como escribirían sus notas a mano. Aunque no tengo nada en contra de eso, creo que escribir en LaTeX es una tarea intrínsecamente distinta.

Si has trabajado conmigo haciendo matemáticas, sobre todo escribiendo en LaTeX, sabes que tengo opiniones muy tercas sobre cómo se debe escribir el código. Hacerlo de cierta manera no solo me da tranquilidad: de verdad creo que mejora bastante nuestra productividad. Por eso decidí escribir una entrada con una guía, llena de opiniones, para escribir artículos en LaTeX, y aquí estamos.

**Aclaración**: si eres coautor mío, o incluso mi amigo, y algo de lo que digo se siente personal, te pido una disculpa de antemano. No es mi intención criticar. Sé que muchas de estas cosas nos importan más a los ñoños de LaTeX como yo, y lo que intento es hacerte la vida más fácil compartiendo algunas herramientas útiles. Dicho esto, esta entrada es un conjunto de opiniones, y eso significa, por supuesto, que no tienes que estar de acuerdo con todas. Pero creo que si sigues mis prácticas (o al menos las que te hagan sentido), tu vida va a mejorar.

Al final, esto quedó más largo de lo que esperaba, así que lo dividí en varias entradas. Las entradas son estas:

- [Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/)
- [Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/)
- [Cómo escribir artículos en LaTeX, según mis nervios 3: Referencias inteligentes](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/)
- [Cómo escribir artículos en LaTeX, según mis nervios 4: Control de versiones y LaTeXDiff](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/) (ya estás aquí)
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

En esta cuarta entrada voy a hablar de control de versiones y LaTeXDiff.

## Opinión 6: Usa el control de versiones de manera inteligente

En una [entrada anterior](https://anteromontonio.github.io/blog/2026/git-para-matematicos/) (que no es de esta serie) expliqué lo básico de cómo usar git para escribir artículos en LaTeX. En mi opinión, git es la mejor manera de llevar el control de tus versiones, pero esta entrada no se trata necesariamente de eso: si git no es lo tuyo, no te preocupes, aquí también hay algo para ti.

Esta entrada se trata de [LaTeXDiff](https://www.ctan.org/pkg/latexdiff), una herramienta que compara dos versiones de un documento de LaTeX y marca los cambios. Es muy útil, y creo que los matemáticos la usamos muy poco. Te voy a mostrar cuatro maneras de usarla. Cada nivel es un poquito más complicado que el anterior, pero también te da más flexibilidad. La idea es que haya uno para cada quien, según qué tan a gusto te sientas con estas herramientas, así que **solo tienes que leer la siguiente sección y el nivel que te acomode**:

| Nivel | Qué necesitas | Dónde viven tus versiones viejas |
|---|---|---|
| [1: En línea](#nivel-1-latexdiff-en-línea) | Un navegador | Archivos `zip` en la carpeta `diff` |
| [2: Overleaf](#nivel-2-latexdiff-en-overleaf) | Un proyecto en Overleaf | Snapshots en la carpeta `diff` |
| [3: Tu computadora](#nivel-3-latexdiff-en-tu-computadora) | LaTeX y una terminal | Snapshots en la carpeta `diff` |
| [4: Git](#nivel-4-latexdiff-con-git) | Lo mismo que en el nivel 3, y git | Tus commits |

### Lo que todos los niveles tienen en común

**El proyecto**. Voy a suponer, como en las entradas anteriores, que tu proyecto sigue la estructura de archivos que recomiendo en [la primera entrada de esta serie](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/): el archivo principal es `riemannHypothesis.tex`, tus secciones están en `src` y hay una carpeta llamada `diff`. El archivo principal carga las secciones con su ruta desde la carpeta principal, por ejemplo `\input{src/intro.tex}`. Si no sigues esa estructura, vas a tener que adaptar las instrucciones a la tuya.

**Las fechas**. Digamos que hoy es 1 de enero de 2027, que tu propósito de Año Nuevo es, ahora sí, terminar ese artículo, y que quieres ver qué ha cambiado desde el 30 de diciembre de 2026 (si la respuesta es "nada", no te preocupes: estabas de vacaciones). En los nombres de los archivos escribo las fechas como `AA-MM-DD`, así que `26-12-30` siempre es la versión vieja y `27-01-01` siempre es la actual. Por supuesto, cámbialas por tus propias fechas.

**El resultado**. Al final, tu carpeta `diff` se va a ver así:
```text
diff/
├── 26-12-30_riemannHypothesis.tex
├── 27-01-01_riemannHypothesis.tex
└── 27-01-01_riemannHypothesis_diff.pdf
```
- El archivo que termina en `_diff.pdf` es el *PDF con los cambios resaltados*: la versión actual de tu artículo, donde lo que cambió desde la versión vieja aparece en rojo y azul.
- Los otros dos son *snapshots*: el código de todo el proyecto en una fecha dada, en un solo archivo. Lo más probable es que no compilen dentro de esta carpeta, pero no pasa nada: no están ahí para compilarlos, sino para comparar con ellos y para que tengas un respaldo de tu código.

Hay dos excepciones: en el nivel 1 los snapshots son archivos `zip`, y en el nivel 4 no los necesitas, porque git ya guarda tus versiones viejas. Si te soy sincero, guardar snapshots cuando usas git no es una buena práctica, pero he conocido gente (sí, coautores míos) a la que tener este archivo le da tranquilidad. Si es tu caso, puedes crearlo como en el nivel 3.

**La primera vez**. En los niveles 1, 2 y 3 solo puedes comparar con un snapshot que ya tengas. Si no tienes ninguno, crea el de hoy y regresa cuando hayas cambiado algo. No compares dos versiones del mismo día: sus snapshots se llaman igual, así que el segundo reemplaza al primero.

### Nivel 1: LaTeXDiff en línea

La idea es subir las dos versiones de tu proyecto a una página que marca los cambios por ti.

1. Crea un archivo `zip` con todo lo que necesitas para compilar tu artículo (incluido, por supuesto, `riemannHypothesis.tex`), pero **no incluyas la carpeta `diff`**. Ponle de nombre `27-01-01_riemannHypothesis.zip` y guárdalo en la carpeta `diff`. Este es tu snapshot: lo vas a usar la próxima vez y, si algún día necesitas el código de esta versión, solo tienes que descomprimirlo.
2. Ve a [la página de LaTeXDiff de TheLaTeXLab](https://thelatexlab.com/latexdiff-online/), elige la opción de subir un proyecto y sube tus dos archivos `zip`: `26-12-30_riemannHypothesis.zip` como el original y `27-01-01_riemannHypothesis.zip` como el revisado.
3. Descarga el archivo `tex` con los cambios resaltados y cámbiale el nombre a `27-01-01_riemannHypothesis_diff.tex`.
4. Pon este archivo junto a `riemannHypothesis.tex` y compílalo ahí, porque todavía necesita tus imágenes y tu archivo `.bib`. Luego mueve el PDF con los cambios resaltados a la carpeta `diff` y borra el archivo `tex` que descargaste.

#### Notas del nivel 1

- Da igual si trabajas en tu computadora o en Overleaf: Overleaf [empaqueta tu proyecto por ti](https://www.overleaf.com/learn/how-to/Exporting_your_work_from_Overleaf%C2%A0).
- Si ya le sabes a `latexpand`, puedes usarlo para juntar cada versión de tu proyecto en un solo archivo y comparar los dos archivos `tex` en lugar de los `zip`.
- La página acepta archivos `zip` de hasta 5 MB, así que puede que esto no funcione si tu proyecto es muy grande.
- Si te preocupa la privacidad, quizá quieras saltarte este nivel. La página dice que borra tus archivos de inmediato, pero de todos modos estás subiendo tu proyecto al servidor de alguien más.

### Nivel 2: LaTeXDiff en Overleaf

LaTeXDiff ya está instalado en Overleaf, así que puedes usarlo directamente desde ahí. Hay varias maneras de hacerlo (las encuentras con una búsqueda rápida en Google); esta es la más simple que encontré. La idea es usar un archivo llamado `latexmkrc` para decirle a Overleaf que cree el snapshot y el PDF con los cambios resaltados cada vez que recompilas.

#### Configúralo (solo una vez)

1. Revisa la configuración de tu proyecto: el documento principal debe ser `riemannHypothesis.tex` y el compilador debe ser pdfLaTeX (lo más probable es que ya esté así).
2. Crea un archivo en **la carpeta principal de tu proyecto, que se llame exactamente** `latexmkrc`, con el siguiente código:

   ```perl
   use POSIX qw(strftime);

   # El snapshot con el que quieres comparar: edita esta línea
   my $old = 'diff/26-12-30_riemannHypothesis.tex';

   my $doc  = 'riemannHypothesis';
   my $name = strftime('%y-%m-%d', localtime) . "_$doc";
   $go_mode = 1;   # vuelve a crear todo cada vez que recompilas

   # Snapshot de la versión actual
   system("latexpand --keep-comments $doc.tex > $name.tex");

   # PDF con los cambios resaltados, si el snapshot viejo existe
   if (-e $old) {
       system("latexdiff $old $name.tex > marked.tex");
       $pdflatex = "pdflatex %O marked && cp %D ${name}_diff.pdf";
   }
   ```

3. Recompila. Vas a ver tu documento normal, porque todavía no hay nada con que comparar.
4. Dale clic a *Logs and output files*, baja hasta [*Other logs and files*](https://docs.overleaf.com/navigating-in-the-editor/generated-files) y descarga el archivo `tex` que empieza con la fecha de hoy. Este es tu primer snapshot: súbelo a la carpeta `diff`. En nuestro ejemplo hiciste esto el 30 de diciembre, así que se llama `26-12-30_riemannHypothesis.tex`.

#### Compara versiones (cada vez que lo necesites)

1. Revisa que la línea de `$old` en `latexmkrc` tenga el nombre del snapshot con el que quieres comparar, y recompila. Ahora la vista previa muestra el PDF con los cambios resaltados.
2. Descarga el snapshot nuevo y el PDF con los cambios resaltados desde *Other logs and files*, y sube los dos a la carpeta `diff`. **Son temporales y se vuelven a crear cada vez que recompilas**, así que descarga cualquier versión que quieras conservar.
3. Para regresar a tu documento normal, cambia la línea por `my $old = '';`.

#### Notas del nivel 2

- Si usas el control de cambios de Overleaf (*track changes*), acepta todos los cambios pendientes antes de comparar.
- No recompiles con un snapshot abierto en el editor, porque Overleaf va a tratar de compilar ese archivo. Primero abre `riemannHypothesis.tex` o una de tus secciones.
- Con una cuenta gratuita, Overleaf solo te muestra las últimas 24 horas del historial, más las versiones a las que les hayas puesto una etiqueta. Esta es una buena razón para guardar un snapshot en cada momento importante, como cuando mandas el artículo a una revista.
- Si solo tienes un archivo `zip` de una versión más vieja, súbelo a Overleaf como un proyecto aparte, agrega el mismo `latexmkrc` y recompila. Descarga el snapshot, ponle en el nombre la fecha de esa versión y súbelo a la carpeta `diff` de tu proyecto real.

### Nivel 3: LaTeXDiff en tu computadora

Este nivel es para ti si no te da miedo instalar cosas y correr comandos en una terminal. La idea es la misma que en el nivel 2, pero los archivos se guardan directo en la carpeta `diff`, así que no hay nada que descargar ni que subir.

Necesitas `latexpand` (junta todas tus secciones en un solo archivo), `latexdiff` (marca los cambios) y `latexmk` (crea el PDF). Si tienes la instalación completa de TeX Live o de MacTeX, ya los tienes.

{% details Cómo instalar las herramientas si no las tienes (niveles 3 y 4) %}
Con TeX Live (puede que necesites `sudo`):
```bash
tlmgr install latexmk latexpand latexdiff git-latexdiff
```

En Debian o Ubuntu:
```bash
sudo apt install latexmk latexdiff texlive-extra-utils
```

En Windows con MiKTeX, instala `latexmk`, `latexpand` y `latexdiff` desde la consola de MiKTeX, e instala también Perl (por ejemplo, Strawberry Perl).

Solo necesitas `git-latexdiff` para el nivel 4. Si tu instalación de TeX no lo ofrece, descarga el script de [su página en CTAN](https://ctan.org/tex-archive/support/git-latexdiff) y ponlo en una carpeta que esté en tu `PATH`.
{% enddetails %}

Abre una terminal en la carpeta principal de tu proyecto, donde está `riemannHypothesis.tex`. Si este es tu primer snapshot, solo necesitas los pasos 1 y 2.

1. Elige el snapshot viejo y define el nombre de hoy:

   ```bash
   mkdir -p diff
   OLD=diff/26-12-30_riemannHypothesis.tex
   NAME=diff/$(date +%y-%m-%d)_riemannHypothesis
   ```

2. Crea el snapshot de la versión actual:

   ```bash
   latexpand --keep-comments riemannHypothesis.tex > "$NAME.tex"
   ```

3. Crea el PDF con los cambios resaltados:

   ```bash
   latexdiff "$OLD" "$NAME.tex" > "${NAME}_diff.tex"
   latexmk -pdf -auxdir=diff/tmp -outdir=diff "${NAME}_diff.tex"
   ```

4. Borra los archivos que ya no necesitas. El snapshot y el PDF con los cambios resaltados se quedan:

   ```bash
   rm -r diff/tmp
   rm "${NAME}_diff.tex"
   ```

#### Notas del nivel 3

- Corre siempre los comandos desde la carpeta principal. Si no, LaTeX no va a encontrar los archivos de `src`.
- En Windows, usa PowerShell 7.4 o más nuevo, porque las versiones más viejas pueden guardar los archivos con la codificación equivocada. Lo único distinto es el paso 1:

  ```powershell
  mkdir -Force diff
  $OLD = "diff/26-12-30_riemannHypothesis.tex"
  $NAME = "diff/$(Get-Date -Format 'yy-MM-dd')_riemannHypothesis"
  ```

- Si tienes una copia de una versión más vieja, todavía puedes crear su snapshot. Descomprímela en algún lado y corre esto desde tu proyecto, con la ruta y la fecha correctas:

  ```bash
  (cd ruta/a/la/version/vieja && latexpand --keep-comments riemannHypothesis.tex) > diff/26-12-30_riemannHypothesis.tex
  ```

### Nivel 4: LaTeXDiff con git

Este es el nivel que yo uso. Si tu proyecto ya está en git, cada commit es un snapshot, así que solo tienes que decir con cuál quieres comparar. La herramienta [`git latexdiff`](https://ctan.org/pkg/git-latexdiff) hace por ti todos los pasos del nivel 3. También viene en las instalaciones completas de TeX Live y de MacTeX (si no la tienes, échale un ojo al bloque del nivel 3). En Windows, usa Git Bash, que viene con git.

#### Configúralo (solo una vez)

1. El comando `git latexdiff` tiene un montón de opciones, así que guardo las que uso en un alias llamado `git ld`. Para tenerlo tú también, agrega esto al archivo `.gitconfig` de tu carpeta de usuario (si ya tiene una sección `[alias]`, agrega solo el resto):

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

2. Los archivos de `diff` siempre se pueden volver a crear, así que no hace falta hacerles commit. Agrega la línea `diff/` al archivo `.gitignore` de tu proyecto.

{% details Lo que quizá quieras cambiar en el alias %}
- `--biber`: si tu artículo usa `bibtex`, cámbialo por `-b`.
- `--type=CCHANGEBAR`: el texto nuevo sale en azul y el texto borrado en rojo, con una barra en el margen.
- `PICTUREENV=(...)`: los ambientes donde no se marcan los cambios, porque las marcas normalmente los rompen. Si otro ambiente te da problemas, agrégalo a la lista.
{% enddetails %}

#### Compara versiones (cada vez que lo necesites)

1. Haz commit de tus cambios.
2. Corre `git log --format=reference` para ver la lista de tus commits, con sus fechas. Cada línea empieza con el código de un commit, como `a1b2c3d`. Busca el commit con el que quieres comparar; en nuestro ejemplo, el último del 30 de diciembre.
3. Escribe ese código, el archivo principal y el nombre del PDF con los cambios resaltados, en ese orden:

   ```bash
   git ld a1b2c3d riemannHypothesis.tex diff/27-01-01_riemannHypothesis_diff.pdf
   ```

Si no quieres andar buscando códigos, usa **tags**. Un tag es un nombre que le pones a un commit, así que es una buena manera de marcar momentos importantes, como cuando mandas el artículo a una revista. Lo creas una sola vez (aquí [la documentación](https://git-scm.com/book/es/v2/Fundamentos-de-Git-Etiquetado)), y luego lo puedes escribir en lugar del código:

```bash
git tag enviado a1b2c3d
git ld enviado riemannHypothesis.tex diff/27-01-01_riemannHypothesis_diff.pdf
```

#### Notas del nivel 4

- Para comparar dos versiones viejas entre sí, escribe los dos códigos (o tags): `git ld a1b2c3d e4f5a6b riemannHypothesis.tex ...`
- Para incluir los cambios a los que todavía no les haces commit, escribe `--` como segunda versión: `git ld a1b2c3d -- riemannHypothesis.tex ...`
- `git latexdiff` solo puede ver los archivos que están en git. Si tienes secciones o imágenes nuevas, primero hazles `git add`.
- La carpeta `diff` debe existir. Si no, te quedas sin el PDF con los cambios resaltados.
- Los tags se quedan en tu computadora hasta que les haces push. Para compartir uno con tus coautores, corre `git push origin enviado`.

### Si no te gusta el resultado, o no compila

LaTeXDiff tiene muchas opciones. Estas son algunas de las más útiles:

| Opción | Efecto |
|---|---|
| `--type=CCHANGEBAR` | Texto rojo y azul con una barra en el margen, en lugar de subrayado y tachado |
| `--type=CHANGEBAR` | Solo la barra en el margen; el texto borrado no se muestra |
| `--math-markup=whole` | Trata cada ecuación que cambió como un solo bloque |
| `--graphics-markup=none` | No marca las imágenes que cambiaron |

En el nivel 1, la página ofrece algunas de ellas en sus opciones avanzadas. En los niveles 2 y 3, escríbelas justo después de `latexdiff`, por ejemplo `latexdiff --type=CCHANGEBAR "$OLD" ...`. En el nivel 4, cámbialas en el alias.

Si la versión con los cambios resaltados no compila, primero revisa que las dos versiones compilen por su cuenta. Si sí compilan, usa `--math-markup=whole` y, si con eso no basta, prueba con `--math-markup=off`. Además, si te cambias del nivel 2 al 3 o al 4, borra el archivo `latexmkrc` de tu proyecto, porque interfiere con ellos.

Este es el final de la cuarta entrada de esta serie. En [la siguiente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-5/) voy a hablar de scripts para automatizar tareas y empaquetar tu artículo.
