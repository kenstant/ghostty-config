#!/usr/bin/env bash
#
# Apply a Ghostty theme to the current surface only (OSC sequences).
# Reset with: ghostty-surface-theme.sh --reset
# Show name: ghostty-surface-theme.sh --show

set -euo pipefail

CFG_DIR="${GHOSTTY_USER_CONFIG:-$HOME/.config/ghostty}"
THEME="${1:-}"

if [[ -z "$THEME" ]]; then
  echo "Usage: ghostty-surface-theme.sh <theme-name>" >&2
  echo "       ghostty-surface-theme.sh --reset" >&2
  echo "       ghostty-surface-theme.sh --show" >&2
  echo "Run 'ghostty +list-themes' to list themes." >&2
  exit 1
fi

default_theme() {
  local conf="$CFG_DIR/base.conf"
  local name=""
  if [[ -f "$conf" ]]; then
    name="$(awk -F' *= *' '/^theme[[:space:]]*=/{print $2; exit}' "$conf")"
    name="${name%\"}"
    name="${name#\"}"
  fi
  printf '%s' "${name:-iTerm2 Light Background}"
}

state_file() {
  local dir="$CFG_DIR/state"
  mkdir -p "$dir" 2>/dev/null || true
  local tty_key
  tty_key="$(printf '%s' "${TTY:-unknown}" | tr '/:' '__')"
  printf '%s/theme-%s' "$dir" "$tty_key"
}

remember_theme() {
  printf '%s\n' "$1" > "$(state_file)" 2>/dev/null || true
}

print_label() {
  printf '\r\033[K# 主题: %s\n' "$1"
}

if [[ "$THEME" == "--show" ]]; then
  current=""
  sf="$(state_file)"
  if [[ -f "$sf" ]]; then
    current="$(<"$sf")"
  fi
  if [[ -z "$current" ]]; then
    print_label "$(default_theme) (默认)"
  else
    print_label "$current"
  fi
  exit 0
fi

if [[ "$THEME" == "--reset" ]]; then
  printf '\e]110\a'
  printf '\e]111\a'
  printf '\e]112\a'
  printf '\e]117\a'
  printf '\e]119\a'
  printf '\e]104\a'
  name="$(default_theme)"
  remember_theme "$name"
  print_label "$name"
  exit 0
fi

THEME_FILE=""
for dir in \
  "/Applications/Ghostty.app/Contents/Resources/ghostty/themes" \
  "/usr/share/ghostty/themes" \
  "$CFG_DIR/themes"; do
  if [[ -f "$dir/$THEME" ]]; then
    THEME_FILE="$dir/$THEME"
    break
  fi
done

if [[ -z "$THEME_FILE" ]]; then
  echo "Theme '$THEME' not found" >&2
  exit 1
fi

while IFS='= ' read -r key value; do
  [[ -z "$key" || "$key" == \#* ]] && continue
  case "$key" in
    foreground)            printf '\e]10;%s\a' "$value" ;;
    background)            printf '\e]11;%s\a' "$value" ;;
    cursor-color)          printf '\e]12;%s\a' "$value" ;;
    selection-background)  printf '\e]17;%s\a' "$value" ;;
    selection-foreground)  printf '\e]19;%s\a' "$value" ;;
    palette)
      IFS='=' read -r idx color <<< "$value"
      printf '\e]4;%s;%s\a' "$idx" "$color"
      ;;
  esac
done < "$THEME_FILE"

remember_theme "$THEME"
print_label "$THEME"
