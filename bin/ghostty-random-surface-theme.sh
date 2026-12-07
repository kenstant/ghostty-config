#!/usr/bin/env bash
#
# Pick a random built-in Ghostty theme and apply it to the current surface.

set -euo pipefail

CFG_DIR="${GHOSTTY_USER_CONFIG:-$HOME/.config/ghostty}"
APPLY="$CFG_DIR/bin/ghostty-surface-theme.sh"

if [[ ! -x "$APPLY" ]]; then
  echo "ghostty-surface-theme.sh not found or not executable: $APPLY" >&2
  exit 1
fi

if ! command -v ghostty >/dev/null 2>&1; then
  echo "ghostty CLI not found in PATH" >&2
  exit 1
fi

themes=()
while IFS= read -r line; do
  line="${line% (resources)}"
  [[ -n "$line" ]] && themes+=("$line")
done < <(ghostty +list-themes 2>/dev/null)

if (( ${#themes[@]} == 0 )); then
  echo "No themes returned by 'ghostty +list-themes'" >&2
  exit 1
fi

theme="${themes[RANDOM % ${#themes[@]}]}"
"$APPLY" "$theme"
