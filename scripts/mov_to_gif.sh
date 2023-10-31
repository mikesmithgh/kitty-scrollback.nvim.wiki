#!/usr/bin/env bash
# example:
# ls -1 assets/*.mov | xargs -I {} ../scripts/mov_to_gif.sh {}

set -e

mov_filename_with_ext="$1"
mov_filename=${mov_filename_with_ext%.mov}

mkdir -p "$mov_filename-frames"
ffmpeg -i "$mov_filename_with_ext" -r 10 "$mov_filename-frames/frame%04d.png"

gifski --width 2000 --height 800 -o "$mov_filename.gif" "$mov_filename"-frames/frame*.png

rm -rf "$mov_filename-frames"
