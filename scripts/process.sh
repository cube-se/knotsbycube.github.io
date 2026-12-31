#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [[ -d assets/photos ]]; then
  find assets/photos -maxdepth 1 -type f -delete
fi

mkdir -p assets/photos

watermark="assets/watermark/watermark-d.png"
if [[ ! -f "$watermark" ]]; then
  printf 'Watermark not found: %s\n' "$watermark" >&2
  exit 1
fi

index=1
for photo in uploads/*; do
  [[ -f "$photo" ]] || continue
  extension="${photo##*.}"
  output="assets/photos/copyright_knots_by_cube_${index}.${extension}"
  printf '[%d] Processing %s -> %s\n' "$index" "$photo" "$output"
  magick "$photo" -auto-orient -resize '398x530^' -gravity center -extent 398x530 -colorspace Gray \
    \( "$watermark" -resize 120x40 \) -gravity southeast -geometry +12+12 -composite \
    -quality 80 -strip "$output"
  ((index += 1))
done

printf 'Done: processed %d photos.\n' "$((index - 1))"
