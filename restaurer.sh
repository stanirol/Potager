#!/usr/bin/env bash
# Restaure l’archive plate : les doubles tirets bas codent les séparateurs '/'.
set -euo pipefail
shopt -s nullglob
for flat in *; do
  [[ -f "$flat" ]] || continue
  [[ "$flat" == "LISEZMOI_RESTRUCTURATION.md" || "$flat" == "restaurer.sh" ]] && continue
  case "$flat" in
    github__*) rel=".github/${flat#github__}"; rel="${rel//__/\/}" ;;
    *__*) rel="${flat//__/\/}" ;;
    *) continue ;;
  esac
  mkdir -p "$(dirname "$rel")"
  mv -- "$flat" "$rel"
done
