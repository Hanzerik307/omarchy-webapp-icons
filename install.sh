#!/usr/bin/env bash
# Install theme-aware Omarchy web app icons from this package.
#
# Copies the selected (or all) *.svg.tpl files into the active icon set as user
# overlays and redraws icons in the current theme's colors. Desktop entries and
# any downloaded PNGs are left alone.
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

usage() {
  echo "Usage: $0 [icon-name ...]" >&2
  echo "  Installs the named icon templates (e.g. reddit twitch), or all templates if none given." >&2
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

for cmd in omarchy-icons-current omarchy-theme-set-icons; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "This does not look like an Omarchy system: $cmd not found." >&2
    exit 1
  fi
done

set_id=$(omarchy-icons-current --id | tr -d '[:space:]')
if [[ -z $set_id ]]; then
  echo "Could not determine the active icon set." >&2
  exit 1
fi

templates=()
if [[ $# -gt 0 ]]; then
  for name in "$@"; do
    name=${name%.svg.tpl}
    tpl="$here/$name.svg.tpl"
    if [[ ! -f $tpl ]]; then
      echo "Unknown icon template: $name (expected $tpl)" >&2
      exit 1
    fi
    templates+=("$tpl")
  done
else
  while IFS= read -r -d '' tpl; do
    templates+=("$tpl")
  done < <(find "$here" -maxdepth 1 -type f -name '*.svg.tpl' -print0 | sort -z)
fi

if [[ ${#templates[@]} -eq 0 ]]; then
  echo "No icon templates found in $here" >&2
  exit 1
fi

dest_dir="$HOME/.config/omarchy/icons/$set_id"
mkdir -p "$dest_dir"

for tpl in "${templates[@]}"; do
  install -m 0644 "$tpl" "$dest_dir/$(basename "$tpl")"
  echo "Installed $dest_dir/$(basename "$tpl")"
done

# Leave any downloaded PNGs in place. Omarchy's shell indexes icons by basename
# and prefers SVG over PNG, so themed templates win, and PNGs stay as fallbacks.

omarchy-theme-set-icons

theme=$(omarchy theme current 2>/dev/null || true)
failed=0
for tpl in "${templates[@]}"; do
  base=$(basename "$tpl" .svg.tpl)
  if [[ -e "$HOME/.local/state/omarchy/current/icons/$base.svg" ]]; then
    echo "Active: $base ($set_id${theme:+, theme: $theme})"
  else
    echo "Installed but did not render: $base" >&2
    echo "  Check the active theme, then run: omarchy-theme-set-icons" >&2
    failed=1
  fi
done

if [[ $failed -ne 0 ]]; then
  exit 1
fi

echo "Icons redraw automatically on every theme change."
