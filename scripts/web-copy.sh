#!/bin/sh
# Make a web copy of one photograph for the site.
#   scripts/web-copy.sh <source photo> <name>   ->  _originals/workshop/<name>.jpg
# 1800 px wide, a master the templates size down (1000 at most is served); turned
# upright; all metadata (location included) removed, since this repo is public.
# Then add an [[extra.images]] entry with src and alt to a page in content/.
set -eu
out="$(cd "$(dirname "$0")/.." && pwd)/_originals/workshop/$2.jpg"
mkdir -p "$(dirname "$out")"
[ ! -e "$out" ] || { echo "$out exists" >&2; exit 1; }
magick "$1" -auto-orient -resize '1800x>' -strip -interlace JPEG -quality 84 "$out"
