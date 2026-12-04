#!/usr/bin/env bash
# 記事ごとの OGP 画像を static/ogp/auto/ に生成する（コミットしない。CI のビルド時に作る）。
# 使い方: scripts/gen-ogp.sh <fontDir>   ※ tcardgen が PATH にあること
set -euo pipefail
cd "$(dirname "$0")/.."
font_dir="${1:?usage: gen-ogp.sh <fontDir>}"
out=static/ogp/auto
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$out"

find content/posts -name index.md | sort | while read -r f; do
  dir="$(dirname "$f")"
  name="$(echo "${dir#content/}" | tr '/' '-')"   # layouts/partials/head.html と同じ命名規則
  src="$tmp/$name.md"
  cp "$f" "$src"
  # tcardgen は author 必須。無ければ補う
  if ! grep -q '^author:' "$src"; then
    sed -i '0,/^---$/!{0,/^---$/s/^---$/author: ["@_uhzz_"]\n---/}' "$src"
  fi
  tcardgen -c tcardgen.config.yaml -f "$font_dir" -t static/ogp/title_template.png \
    -o "$out/$name.png" "$src" >/dev/null 2>"$tmp/err" \
    || echo "skip $f: $(tail -1 "$tmp/err")" >&2   # categories 等が無い記事は代替画像を使う
done
echo "generated $(ls "$out" | wc -l) images in $out"
