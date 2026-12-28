#!/bin/sh
# Splits each full-colour drawing in art/ into one white drawable per ink, which the watch face tints.
#
# Inks stack in the order below. Each layer also covers every ink above it, so no paper shows through at the seams.
set -eu
cd "$(dirname "$0")/.."

inks="body:F3E6C4 yellow:F4C21C red:D5341F green:1E7044 shade:14203C line:14110F"
out=watchface/src/main/res/drawable-nodpi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$out"

for svg in art/*.svg; do
    name=$(basename "$svg" .svg)
    below=""
    for ink in $inks; do
        colour=${ink#*:}
        if grep -q "#$colour" "$svg"; then
            # Inks below this one become black, which the mask hides. Everything else becomes white.
            sed -E "$below s/#[0-9A-F]{6}/#ffffff/g; s/#hide/#000000/g; s/^(<svg [^>]*>)/\1<mask id=\"ink\" maskUnits=\"userSpaceOnUse\" x=\"0\" y=\"0\" width=\"450\" height=\"450\">/; s/^<\/svg>/<\/mask><rect width=\"450\" height=\"450\" fill=\"#ffffff\" mask=\"url(#ink)\"\/><\/svg>/" "$svg" > "$tmp/ink.svg"
            resvg "$tmp/ink.svg" "$out/${name}_${ink%%:*}.png"
        fi
        below="$below s/#$colour/#hide/g;"
    done
done
