#!/usr/bin/env bash
# Fetch pinned squirelsoft/squirrel-core into ./libs (sparse).
set -euo pipefail
pin_file="${1:-squirrel-core.pin}"
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"
pin=$(tr -d '[:space:]' < "$pin_file")
shift || true
if [[ $# -gt 0 ]]; then
  needed=(); for L in "$@"; do needed+=("libs/$L"); done
else
  needed=(libs/sqgui libs/sqfelica libs/squirrelnum)
fi
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
git clone --filter=blob:none --no-checkout https://github.com/squirelsoft/squirrel-core.git "$tmp/core"
git -C "$tmp/core" sparse-checkout init --cone
git -C "$tmp/core" sparse-checkout set "${needed[@]}"
git -C "$tmp/core" checkout "$pin"
mkdir -p libs
for d in "$tmp"/core/libs/*; do
  [[ -e "$d" ]] || continue
  name=$(basename "$d")
  rm -rf "libs/$name"
  cp -a "$d" "libs/$name"
done
echo "fetched squirrel-core@$pin into libs/"
