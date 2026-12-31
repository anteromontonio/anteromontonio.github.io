---
layout: post
title: "Cómo escribir artículos en LaTeX, según mis nervios 5: Scripts para automatizar tareas y empaquetar tu artículo"
date: 2026-12-31
tags:
  - maths
  - productivity
  - git
  - overleaf
  - LaTeX
language: es-mx
giscus_comments: true
pretty_table: true
last_updated: 2026-12-31
---

You can read the English version of this post [here](https://anteromontonio.github.io/blog/2026/an-opinionated-way-of-writing-math-papers-5/).

{% details Introducción y lista de entradas (sáltatela si vienes de la entrada anterior) %}
Muchos matemáticos que conozco escriben en LaTeX de una manera muy ingenua y directa, tal como escribirían sus notas a mano. Aunque no tengo nada en contra de eso, creo que escribir en LaTeX es una tarea intrínsecamente distinta.

Si has trabajado conmigo haciendo matemáticas, sobre todo escribiendo en LaTeX, sabes que tengo opiniones muy tercas sobre cómo se debe escribir el código. Hacerlo de cierta manera no solo me da tranquilidad: de verdad creo que mejora bastante nuestra productividad. Por eso decidí escribir una entrada con una guía, llena de opiniones, para escribir artículos en LaTeX, y aquí estamos.

**Aclaración**: si eres coautor mío, o incluso mi amigo, y algo de lo que digo se siente personal, te pido una disculpa de antemano. No es mi intención criticar. Sé que muchas de estas cosas nos importan más a los ñoños de LaTeX como yo, y lo que intento es hacerte la vida más fácil compartiendo algunas herramientas útiles. Dicho esto, esta entrada es un conjunto de opiniones, y eso significa, por supuesto, que no tienes que estar de acuerdo con todas. Pero creo que si sigues mis prácticas (o al menos las que te hagan sentido), tu vida va a mejorar.

Al final, esto quedó más largo de lo que esperaba, así que lo dividí en varias entradas. Las entradas son estas:

- [Cómo escribir artículos en LaTeX, según mis nervios 1: Código amigable y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/)
- [Cómo escribir artículos en LaTeX, según mis nervios 2: Modo draft/final y notas al margen](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/)
- [Cómo escribir artículos en LaTeX, según mis nervios 3: Referencias inteligentes](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/)
- [Cómo escribir artículos en LaTeX, según mis nervios 4: Control de versiones y LaTeXDiff](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/)
- Cómo escribir artículos en LaTeX, según mis nervios 5: Scripts para automatizar tareas y empaquetar tu artículo (ya estás aquí)

Estas son las opiniones que vas a encontrar en ellas:

- [Opinión 0: Escribe código amigable](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/#opinión-0-escribe-código-amigable)
- [Opinión 1: Carpetas y estructura de archivos](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/#opinión-1-carpetas-y-estructura-de-archivos)
- [Opinión 2: Trabaja en tu borrador como si fuera la versión final](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/#opinión-2-trabaja-en-tu-borrador-como-si-fuera-la-versión-final)
- [Opinión 3: Usa tus márgenes de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/#opinión-3-usa-tus-márgenes-de-manera-inteligente)
- [Opinión 4: Usa tus referencias de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/#opinión-4-usa-tus-referencias-de-manera-inteligente)
- [Opinión 5: Usa cleveref para citar cosas de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/#opinión-5-usa-cleveref-para-citar-cosas-de-manera-inteligente)
- [Opinión 6: Usa el control de versiones de manera inteligente](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/#opinión-6-usa-el-control-de-versiones-de-manera-inteligente)
- [Opinión 7: Deja que un script haga la parte aburrida](#opinión-7-deja-que-un-script-haga-la-parte-aburrida)
{% enddetails %}

Antes que nada, si solo vienes por la mercancía, aquí la tienes:

**Las notas**. Puedes descargar un PDF con las opiniones de las entradas anteriores [aquí](https://anteromontonio.github.io/assets/latex/an-opinionated-way-of-writing-math-papers.pdf) (está en inglés), por si lo quieres compartir con tus colegas o estudiantes. Dicho esto, te agradecería que mejor los mandaras a mi blog. El PDF no incluye esta entrada, que de todos modos está hecha para leerse en la computadora.

**La plantilla para artículos**. Es una plantilla que ya tiene implementadas todas las opiniones. La puedes conseguir de varias maneras:

- En [este repositorio de GitHub](https://github.com/anteromontonio/paper_template).
- En [este proyecto de Overleaf](https://www.overleaf.com/project/6b34f3ab15924736f080121b/share#4abcbd46fb8b8f9552958743e85e887af0628f15a4509bd8). Es de solo lectura, así que tienes que copiarlo a tu propia cuenta siguiendo [estas instrucciones](https://docs.overleaf.com/managing-projects-and-files/copying-a-project).
- Como [archivo `zip`](https://anteromontonio.github.io/assets/latex/paper_template.zip).

**Los scripts para automatizar tareas**. Tienes que leer el resto de esta entrada para saber exactamente qué hacen:

- [`pack.sh`](https://anteromontonio.github.io/assets/latex/pack.sh): empaqueta todo en un archivo `zip`, listo para mandarlo a una revista o a arXiv.
- [`pack_poorman.sh`](https://anteromontonio.github.io/assets/latex/pack_poorman.sh): hace lo mismo, pero antes usa la opción `poorman` de `cleveref`, como expliqué en [la tercera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/).
- [`snapshot.sh`](https://anteromontonio.github.io/assets/latex/snapshot.sh): guarda un snapshot de tu artículo y lo compara con el último usando `latexdiff`, para darte un PDF con los cambios resaltados.
- [`submit.sh`](https://anteromontonio.github.io/assets/latex/submit.sh): mi script personal, una mezcla de todo lo anterior pero hecha a mi medida.

Ahora sí, lo mero bueno: te voy a explicar qué hacen estos scripts y cómo lo hacen, con la esperanza de que luego los puedas adaptar a lo que tú necesites.

## Opinión 7: Deja que un script haga la parte aburrida

Todo lo que he recomendado en esta serie te hace la vida más fácil *mientras escribes*: un archivo por sección, notas en los márgenes, `cleveref`, `biblatex`... El problema es que el día que mandas tu artículo, la revista quiere justo lo contrario:

| Lo que tienes | Lo que tienes que mandar |
|---|---|
| Un archivo por sección | Un solo archivo `.tex` |
| Modo `draft`, con notas, etiquetas y números de línea | Modo `final` |
| Imágenes en `img` y referencias en `src` | Todo en la misma carpeta |
| `cleveref` | A veces, texto normal y `\ref` |
| `biblatex` | A veces, BibTeX clásico |

Podrías hacer todo esto a mano, pero es tedioso y es muy fácil equivocarse. Peor aún, vas a tener que hacerlo otra vez después del primer reporte de los réferis, y otra vez después del segundo. Mi opinión es que nunca deberías hacer a mano algo que un script puede hacer por ti.

Solo hay una regla, la misma que en [la tercera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/): **un script nunca toca tus archivos**. Crea una copia, y ahí hace todo el trabajo sucio.

### Cómo usar los scripts

Un script no es más que un archivo de texto con los comandos que escribirías en la terminal, uno después del otro. Para usar uno de los míos, descárgalo y ponlo en la carpeta principal de tu proyecto, junto a `riemannHypothesis.tex`. Luego abre una terminal en esa carpeta y córrelo:
```bash
bash pack.sh riemannHypothesis
```

Todos suponen que sigues la estructura de archivos de [la primera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/): tus imágenes están en `img`, y tus secciones y tu archivo `.bib` están en `src`. Los comentarios y los mensajes de los scripts están en inglés.

### `pack.sh`: todo en un archivo `zip`

Vamos a ver el script paso por paso.

**Los nombres**. La primera línea toma el nombre que escribiste después de `pack.sh`. Las otras crean una carpeta para la copia en tu escritorio. Su nombre lleva la fecha y la hora, así que un paquete nuevo no reemplaza a uno viejo:
```bash
name="${1%.tex}"
out=~/Desktop/"${name}_$(date +%y-%m-%d_%H%M)"
mkdir -p "$out"
```

**Un solo archivo**. De esto se encarga `latexpand`, como expliqué en [la primera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/). También quita todos tus comentarios vergonzosos. El `|| exit 1` del final significa "si esto falla, hasta aquí llegamos":
```bash
latexpand "$name.tex" > "$out/$name.tex" || exit 1
```

**Modo `final`**. Si seguiste [la segunda entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-2/), solo tienes que cambiar una palabra en la línea del `\documentclass`. El programa `perl` busca y reemplaza texto en un archivo, y lo más probable es que ya lo tengas en tu computadora:
```bash
perl -pi -e 's/\bdraft\b/final/ if /\\documentclass/' "$out/$name.tex"
```

**Todo en la misma carpeta**. Copiamos las imágenes, las referencias y, si los tienes, los archivos con la clase y el estilo de la revista. La primera línea le dice al script que ignore los tipos de archivo que no tengas:
```bash
shopt -s nullglob
for file in img/*.{pdf,png,jpg,jpeg,eps} src/*.bib *.{cls,sty,bst}
do
    cp "$file" "$out"
done
```

**Las rutas**. Este es el paso que es fácil olvidar: movimos los archivos, pero el código los sigue buscando en `img` y en `src`. Si cargas tus imágenes con `graphicx`, seguramente tienes una línea con `\graphicspath`, como recomendé en [la primera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-1/). El primer comando cambia esa línea, y el segundo quita `img/` y `src/` de todo lo demás:
```bash
perl -pi -e 's|\\graphicspath\{[^\\]*\}|\\graphicspath{ {./} }|' "$out/$name.tex"
perl -pi -e 's#\{(img|src)/#{#g' "$out/$name.tex"
```
Este es el resultado, donde `./` significa "esta misma carpeta":

| En tu artículo | En el paquete |
|---|---|
| `\graphicspath{ {img/} }` | `\graphicspath{ {./} }` |
| `\includegraphics{img/zetaPlot}` | `\includegraphics{zetaPlot}` |
| `\addbibresource{src/riemannHypothesis.bib}` | `\addbibresource{riemannHypothesis.bib}` |

Si no usas `\graphicspath`, el primer comando no hace nada. Si sí lo usas, escríbelo todo en una sola línea, porque `perl` lee el archivo línea por línea.

**Empaqueta todo**. Vamos a la carpeta nueva y creamos el archivo `zip`:
```bash
cd "$out"
zip -q "$out.zip" * || exit 1
```

**Revisa el resultado**. Por último, el script compila la copia y te dice dónde quedó todo:
```text
Done. This is what you have to send: /Users/tero/Desktop/riemannHypothesis_27-01-01_1030.zip
And this is how it looks, check it first: /Users/tero/Desktop/riemannHypothesis_27-01-01_1030/riemannHypothesis.pdf
```
Este PDF no sale de tu proyecto, sino de los archivos que estás a punto de mandar. Eso significa que si se ve bien, la revista tiene todo lo que necesita. **Ábrelo siempre antes de mandar cualquier cosa**.

Aquí abajo tienes el código completo, listo para copiarlo en un archivo que se llame `pack.sh`, o simplemente lo puedes descargar [aquí](https://anteromontonio.github.io/assets/latex/pack.sh).

{% details El código completo de pack.sh %}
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

#### Lo que quizá quieras cambiar

- **Las carpetas**: si las tuyas se llaman de otra manera, cambia `img` y `src` en la línea que empieza con `for` y en el último comando de `perl`.
- **Las imágenes**: si usas otros tipos de archivo, agrégalos a la lista que está entre llaves.
- **La bibliografía**: el paquete lleva tu archivo `.bib`, y [arXiv lo acepta](https://info.arxiv.org/help/submit_tex.html). Si una revista te pide el archivo `.bbl`, lo vas a encontrar en la carpeta de tu escritorio, junto al PDF.

### `pack_poorman.sh`: lo mismo, pero sin `cleveref`

Usa este solo si la revista no acepta `cleveref`. En [la tercera entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-3/) expliqué cómo hacerlo a mano: agregas la opción `poorman`, comentas `hyperref`, compilas, deshaces todos tus cambios y procesas tu archivo. Este script es `pack.sh` con todo eso en medio, justo antes de crear el archivo `zip`. Se usa igual:
```bash
bash pack_poorman.sh riemannHypothesis
```

**Una copia temporal**. Necesitamos compilar una versión modificada del artículo, así que lo hacemos en una carpeta que nadie va a ver nunca. De esa manera no hay nada que deshacer:
```bash
tmp="$(mktemp -d)"
cp "$out"/* "$tmp"
cd "$tmp"
```

**La opción `poorman`**. Aquí está el truco: en lugar de editar el archivo, le damos a LaTeX un poco de código *antes* del archivo. La primera línea agrega la opción `poorman`, la segunda evita que se cargue `hyperref`, y la tercera cambia sus comandos más comunes por versiones inofensivas, para que LaTeX no los extrañe. Luego compilamos dos veces, para que todas las etiquetas estén en su lugar:
```bash
before='\PassOptionsToPackage{poorman}{cleveref}'
before+='\makeatletter\disable@package@load{hyperref}{}\makeatother'
before+='\providecommand\hypersetup[1]{}\providecommand\href[2]{#2}\providecommand\texorpdfstring[2]{#1}'
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null
pdflatex -interaction=nonstopmode -jobname="$name" "$before\input{$name.tex}" > /dev/null
```

**Adiós, `cleveref`**. Ahora ya tenemos el archivo `riemannHypothesis.sed`, y lo usamos exactamente igual que en la tercera entrada:
```bash
sed -f "$name.sed" "$name.tex" | grep -v crefalias > "$out/$name.tex"
```

**Las etiquetas que no existen**. Si tienes un `\cref` a una etiqueta que no existe, `poorman` simplemente lo borra, así que le mandarías "por , tenemos" a la revista. El script busca esas etiquetas y te las muestra:
```bash
if grep "Warning: Reference" "$name.log"; then
    echo "The labels above do not exist, so those references are now empty. Fix them and try again"
fi
```

Aquí abajo tienes el código completo, listo para copiarlo en un archivo que se llame `pack_poorman.sh`, o simplemente lo puedes descargar [aquí](https://anteromontonio.github.io/assets/latex/pack_poorman.sh).

{% details El código completo de pack_poorman.sh %}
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

### `snapshot.sh`: compara con tu última versión

Este hace los cuatro pasos del nivel 3 de [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/), y ni siquiera tienes que escribir el nombre de tu archivo:
```bash
bash snapshot.sh
```

El resultado queda en la carpeta `diff`:
```text
Snapshot of today: diff/27-01-01_riemannHypothesis.tex
Marking what changed since diff/26-12-30_riemannHypothesis.tex...
PDF with the changes: diff/27-01-01_riemannHypothesis_diff.pdf
```

Los comandos `latexpand`, `latexdiff` y `latexmk` son los mismos que en la cuarta entrada. Lo único nuevo es que el script encuentra solito el snapshot viejo:
```bash
for f in diff/[0-9][0-9]-[0-9][0-9]-[0-9][0-9]_"$name".tex
do
    [[ "$f" == "$new.tex" ]] || old="$f"
done
```
Recorre todos tus snapshots en orden alfabético, se salta el de hoy y se queda con el último. Por eso escribo las fechas como `AA-MM-DD`: el orden alfabético también es el orden cronológico.

La primera vez no hay nada con que comparar, así que solo obtienes el snapshot. Para comparar con uno más viejo, escribe su nombre:
```bash
bash snapshot.sh diff/26-12-30_riemannHypothesis.tex
```

Aquí abajo tienes el código completo, listo para copiarlo en un archivo que se llame `snapshot.sh`, o simplemente lo puedes descargar [aquí](https://anteromontonio.github.io/assets/latex/snapshot.sh).

{% details El código completo de snapshot.sh %}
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

#### Si usas git, este no lo necesitas

Con git, cada commit ya es un snapshot, con su fecha, su autor y un mensaje que dice qué hiciste. El script solo te daría una segunda copia de algo que ya tienes, y solo de los días en que te acordaste de correrlo. Mejor usa `git ld` (nivel 4 de [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/)): compara dos commits cualesquiera, y no tienes que guardar ningún archivo extra.

En Overleaf tampoco lo necesitas, porque ahí el archivo `latexmkrc` del nivel 2 hace el mismo trabajo.

Los scripts que empaquetan tu artículo son otra historia. Git guarda tus versiones, pero no las prepara para una revista, así que esos le sirven a todo el mundo.

### `submit.sh`: el que yo uso

Este es `pack.sh` y `pack_poorman.sh` en un solo script, con algunas cosas extra que yo necesito. No crea snapshots porque, como ya sabes a estas alturas, yo uso git. Encuentra solito el archivo principal y las carpetas, así que solo tengo que elegir a dónde va el artículo:

- A una revista (sin `cleveref`):

  ```bash
  bash submit.sh
  ```

- A una revista que tampoco acepta `biblatex`:

  ```bash
  bash submit.sh --bibtex
  ```

- A arXiv (con `cleveref`, y sin números de línea):

  ```bash
  bash submit.sh --arxiv
  ```

La opción `--bibtex` quita `biblatex` del preámbulo y reemplaza `\printbibliography` por los clásicos `\bibliographystyle` y `\bibliography`. Tu archivo `.bib` se queda igual, y justo por eso insisto tanto en que tengas tus referencias en ese formato. Solo funciona si citas con `\cite`, porque comandos como `\textcite` no existen en BibTeX.

También revisa más cosas que los otros. Por ejemplo, te avisa si todavía hay notas en tu código.

Si lo quieres usar, adelante, pero es mucho más largo que los otros. Si lo que quieres es un script para adaptarlo a lo que necesitas, empieza con `pack.sh`.

{% details Todas las opciones de submit.sh %}

| Opción | Efecto |
|---|---|
| `-a`, `--arxiv` | Empaqueta el artículo para arXiv |
| `-b`, `--bibtex` | Reemplaza `biblatex` por BibTeX |
| `--style NOMBRE` | El estilo de la bibliografía para `--bibtex`. Si no eliges uno, es `amsplain` |
| `-c`, `--cleveref` | Conserva `cleveref` |
| `-l`, `--no-linenumbers` | Quita los números de línea |
| `-o`, `--output CARPETA` | Guarda el resultado en otra carpeta, no en el escritorio |
| `-n`, `--no-zip` | Crea una carpeta en lugar de un archivo `zip` |
| `-k`, `--keepdir` | Crea las dos cosas |
| `--no-check` | No compila el resultado. Es más rápido, pero te quedas sin el PDF |
| `-s`, `-i`, `-e` | La carpeta de las referencias, la carpeta de las imágenes y los tipos de imágenes, si los tuyos son distintos |

Si hay varios archivos principales en la misma carpeta, escribe el nombre del que quieres: `bash submit.sh riemannHypothesis.tex`.
{% enddetails %}

Aquí abajo tienes el código completo, listo para copiarlo en un archivo que se llame `submit.sh`, o simplemente lo puedes descargar [aquí](https://anteromontonio.github.io/assets/latex/submit.sh).

{% details El código completo de submit.sh %}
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

### Antes de mandar cualquier cosa

- **Borra tus notas**. Las notas que escribes con `todonotes` no se ven en modo `final`, pero siguen en el código. Si no quieres que el editor lea lo que piensas del Lema 4.1, bórralas. Acuérdate de que cualquiera puede descargar de arXiv el código de tu artículo. Si te soy sincero, mis coautores y yo solo comentamos nuestras notas (para que ahí sigan, por si acaso), y `latexpand` las quita. Tenlo en cuenta.
- **Revisa la plantilla de la revista**. Los scripts no cambian la clase de tu documento. Si la revista te pide que uses la suya, cámbiala en tu archivo principal antes de correrlos.

### Notas sobre los scripts

{% details Úsalos en todos tus artículos %}
Si no quieres tener una copia de los scripts en cada proyecto, ponlos en una carpeta donde tu computadora busque programas. En macOS y Linux, ve a la carpeta donde los descargaste y corre esto, con los que quieras:
```bash
sudo mkdir -p /usr/local/bin
sudo cp pack.sh /usr/local/bin/pack
sudo cp snapshot.sh /usr/local/bin/snapshot
sudo chmod 755 /usr/local/bin/pack /usr/local/bin/snapshot
```
Ahora puedes escribir `pack riemannHypothesis` o `snapshot` en cualquiera de tus proyectos.
{% enddetails %}

- Necesitas `latexpand` y `latexmk`, y también `latexdiff` para los snapshots. Vienen en las instalaciones completas de TeX Live y de MacTeX. Si no los tienes, échale un ojo a [la cuarta entrada](https://anteromontonio.github.io/blog/2026/como-escribir-articulos-en-latex-segun-mis-nervios-4/).
- Los scripts funcionan en macOS y en Linux. No los he probado en Windows, pero habría que correrlos en Git Bash, que viene con git. Ahí no hay programa `zip`, así que tendrías que comprimir la carpeta tú mismo.
- Si trabajas en Overleaf, descarga tu proyecto como archivo `zip` y corre los scripts en tu computadora.
- Los scripts y la plantilla son de dominio público, así que haz con ellos lo que se te dé la gana.

Este es el final de la quinta entrada, y también de esta serie. Si llegaste hasta aquí, ¡gracias! No tienes que seguir todas mis opiniones, pero espero que por lo menos una de ellas haga que tu próximo artículo sea un poco menos doloroso. Y si algún día escribes un artículo conmigo, ya sabes a qué atenerte.
