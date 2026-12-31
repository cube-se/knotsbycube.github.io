#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p assets/photos

index=1
for photo in uploads/*; do
  [[ -f "$photo" ]] || continue
  extension="${photo##*.}"
  output="assets/photos/copyright_knots_by_cube_${index}.${extension}"
  printf '[%d] Processing %s -> %s\n' "$index" "$photo" "$output"
  magick "$photo" -auto-orient -resize '398x530^' -gravity center -extent 398x530 -colorspace Gray -quality 80 -strip "$output"
  ((index += 1))
done

printf 'Done: processed %d photos.\n' "$((index - 1))"
