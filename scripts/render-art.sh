#!/bin/sh
# Renders every named layer in art/*.svg to its own drawable, such as dagger.svg#blade to dagger_blade.png.
set -eu
cd "$(dirname "$0")/.."

out=watchface/src/main/res/drawable-nodpi
mkdir -p "$out"

for svg in art/*.svg; do
    name=$(basename "$svg" .svg)
    for layer in $(sed -nE 's/.*<g id="([a-z]+)".*/\1/p' "$svg"); do
        resvg --export-id "$layer" --export-area-page "$svg" "$out/${name}_$layer.png"
    done
done
