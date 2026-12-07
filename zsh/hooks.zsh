# Ghostty hooks (sourced from ~/.zshrc)
# 快捷键对齐 iTerm2：Cmd+Ctrl+R 随机 / H 回白底 / T 显示 / D 暗色

: "${GHOSTTY_USER_CONFIG:=$HOME/.config/ghostty}"
: "${GHOSTTY_RANDOM_STATE_DIR:=$GHOSTTY_USER_CONFIG/state}"
: "${GHOSTTY_DARK_THEME:=iTerm2 Dark Background}"

if [[ -d "$GHOSTTY_USER_CONFIG/bin" ]]; then
  case ":$PATH:" in
    *":$GHOSTTY_USER_CONFIG/bin:"*) ;;
    *) export PATH="$GHOSTTY_USER_CONFIG/bin:$PATH" ;;
  esac
fi

ghostty-mark-random-theme() {
  mkdir -p "$GHOSTTY_RANDOM_STATE_DIR" 2>/dev/null || return 0
  : >"$GHOSTTY_RANDOM_STATE_DIR/random-theme-pending" 2>/dev/null || true
}

ghostty-random-theme() {
  local script="$GHOSTTY_USER_CONFIG/bin/ghostty-random-surface-theme.sh"
  [[ -x "$script" ]] && "$script"
}

# 恢复 base.conf 当前主题（白底 iTerm2 Light Background）
ghostty-reset-theme() {
  local script="$GHOSTTY_USER_CONFIG/bin/ghostty-surface-theme.sh"
  [[ -x "$script" ]] && "$script" --reset
}

ghostty-show-theme() {
  local script="$GHOSTTY_USER_CONFIG/bin/ghostty-surface-theme.sh"
  [[ -x "$script" ]] && "$script" --show
}

ghostty-dark-theme() {
  local script="$GHOSTTY_USER_CONFIG/bin/ghostty-surface-theme.sh"
  [[ -x "$script" ]] && "$script" "$GHOSTTY_DARK_THEME"
}
