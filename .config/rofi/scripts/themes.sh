#!/usr/bin/env bash
set -euo pipefail
script="${XDG_CONFIG_HOME:-$HOME/.config}/theme/switch.sh"
if [[ -n "${ROFI_INFO:-}" ]]; then
  exec "$script" "$ROFI_INFO"
fi
current_file="${XDG_CONFIG_HOME:-$HOME/.config}/theme/current-theme"
current="tokyo"
[[ -r "$current_file" ]] && IFS= read -r current < "$current_file" || true
for entry in 'tokyo|Tokyo Night' 'everforest-dark|Everforest Dark' 'everforest-light|Everforest Light' 'gruvbox-dark|Gruvbox Material Dark' 'gruvbox-light|Gruvbox Material Light'; do
  id=${entry%%|*}
  label=${entry#*|}
  [[ "$id" == "$current" ]] && label="✓ $label"
  printf '%s\0info\x1f%s\n' "$label" "$id"
done
