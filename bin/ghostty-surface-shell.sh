#!/usr/bin/env bash
#
# Ghostty surface entrypoint: default panes use base.conf theme;
# tab/split shortcuts set a pending flag first, then we randomize here.

set -euo pipefail

CFG_DIR="${GHOSTTY_USER_CONFIG:-$HOME/.config/ghostty}"
PENDING="$CFG_DIR/state/random-theme-pending"
RANDOM_SCRIPT="$CFG_DIR/bin/ghostty-random-surface-theme.sh"

if [[ -f "$PENDING" ]]; then
  rm -f "$PENDING"
  if [[ -x "$RANDOM_SCRIPT" ]]; then
    "$RANDOM_SCRIPT" || true
  fi
fi

shell="${SHELL:-/bin/zsh}"
case "$shell" in
  */zsh) exec -a "-" "$shell" -l ;;
  */bash) exec -a "-" "$shell" -l ;;
  *) exec -a "-" "$shell" -l ;;
esac
