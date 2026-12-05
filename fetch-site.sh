#!/usr/bin/env bash
# Materialise the static Meridian shelf into a publish directory.
#
# GitHub Pages, Netlify and Render all build from this repository, so they all
# pull the same already-built artifact. The canonical static build is the
# Vercel deployment; override MIRROR_SOURCE to point somewhere else.
set -euo pipefail

BASE="${MIRROR_SOURCE:-https://meridian-static.vercel.app}"
OUT="${1:-_site}"
# A deploy that runs while the host's alias is still propagating can pair an
# old asset with a new page. The stamp plus no-cache headers force each file to
# come from the current production build.
STAMP="$(date +%s)"

rm -rf "$OUT"
mkdir -p "$OUT"

while IFS= read -r path; do
  [ -n "$path" ] || continue
  case "$path" in \#*) continue ;; esac
  dest="$OUT/${path#/}"
  mkdir -p "$(dirname "$dest")"
  curl -fsSL --retry 3 --retry-delay 2 --max-time 60 \
    -H 'Cache-Control: no-cache' -H 'Pragma: no-cache' \
    "$BASE/${path#/}?v=$STAMP" -o "$dest"
done < paths.txt

touch "$OUT/.nojekyll"
echo "fetched $(find "$OUT" -type f | wc -l) files into $OUT"
