#!/usr/bin/env bash
# Rebuild the self-hosted web fonts in assets/fonts/.
#
#   Inter      (SIL OFL 1.1, https://rsms.me/inter/)          open alternative to San Francisco
#   Newsreader (SIL OFL 1.1, https://github.com/productiontype/Newsreader)  open alternative to New York
#
# Each style becomes ONE variable woff2 that covers Latin, Latin-1 and Latin Extended-A
# (enough for English, Spanish and Slovene), so a page with č/š/ž does not trigger a
# second "latin-ext" download.
#
# Requires fonttools with woff2 support: pip install 'fonttools[woff]'
# Usage: bin/build-fonts.sh   (run from the repo root)
set -euo pipefail

INTER_VERSION="4.1"
NEWSREADER_BASE="https://raw.githubusercontent.com/google/fonts/main/ofl/newsreader"

OUT="assets/fonts"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Basic Latin, Latin-1, Latin Extended-A, common punctuation, currency, arrows, minus, etc.
UNICODES="U+0000-00FF,U+0100-017F,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2190-2193,U+2212,U+2215,U+FEFF,U+FFFD"
FEATURES="kern,liga,calt,tnum,case,ccmp,locl,mark,mkmk"

subset() { # in.ttf out.woff2
  pyftsubset "$1" --unicodes="$UNICODES" --layout-features="$FEATURES" \
    --flavor=woff2 --output-file="$2" --no-hinting --desubroutinize
}

echo "Downloading Inter $INTER_VERSION..."
curl -fsSL -o "$TMP/inter.zip" "https://github.com/rsms/inter/releases/download/v$INTER_VERSION/Inter-$INTER_VERSION.zip"
unzip -q -o "$TMP/inter.zip" InterVariable.ttf InterVariable-Italic.ttf LICENSE.txt -d "$TMP/inter"

echo "Downloading Newsreader..."
curl -fsSL -o "$TMP/newsreader-italic.ttf" "$NEWSREADER_BASE/Newsreader-Italic%5Bopsz,wght%5D.ttf"
curl -fsSL -o "$TMP/OFL-Newsreader.txt" "$NEWSREADER_BASE/OFL.txt"

# Pin the optical-size axis (keeps files small); keep a weight range for Inter.
fonttools varLib.instancer "$TMP/inter/InterVariable.ttf"        opsz=14 wght=300:700 -o "$TMP/inter-roman.ttf"
fonttools varLib.instancer "$TMP/inter/InterVariable-Italic.ttf" opsz=14 wght=300:700 -o "$TMP/inter-italic.ttf"
fonttools varLib.instancer "$TMP/newsreader-italic.ttf"          opsz=18 wght=400     -o "$TMP/newsreader-italic-static.ttf"

subset "$TMP/inter-roman.ttf"              "$OUT/inter-roman.var.woff2"
subset "$TMP/inter-italic.ttf"             "$OUT/inter-italic.var.woff2"
subset "$TMP/newsreader-italic-static.ttf" "$OUT/newsreader-italic.woff2"

cp "$TMP/inter/LICENSE.txt"   "$OUT/LICENSE-Inter.txt"
cp "$TMP/OFL-Newsreader.txt"  "$OUT/LICENSE-Newsreader.txt"

ls -l "$OUT"/inter-*.woff2 "$OUT"/newsreader-*.woff2
