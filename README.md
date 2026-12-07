# Ghostty 配置

本机配置在 `~/.config/ghostty/`。远程机器不必克隆这个仓库，把文件下载到同一路径即可。

字体用的是 JetBrainsMono Nerd Font，中文回落到苹方。远程没装这款字体时，英文会换成系统字体。

## 只要外观

```bash
mkdir -p ~/.config/ghostty
base=https://raw.githubusercontent.com/kenstant/ghostty-config/main
curl -fsSL -o ~/.config/ghostty/config "$base/config"
curl -fsSL -o ~/.config/ghostty/base.conf "$base/base.conf"
```

然后重开 Ghostty，或按 `Cmd+Shift+,` 重载配置。`config` 和 `base.conf` 必须放在同一个目录。

## 连同换主题快捷键

`Cmd+Ctrl+R/H/T/D` 还依赖 `bin/` 和 `zsh/hooks.zsh`。

```bash
mkdir -p ~/.config/ghostty/bin ~/.config/ghostty/zsh
base=https://raw.githubusercontent.com/kenstant/ghostty-config/main
curl -fsSL -o ~/.config/ghostty/config "$base/config"
curl -fsSL -o ~/.config/ghostty/base.conf "$base/base.conf"
curl -fsSL -o ~/.config/ghostty/zsh/hooks.zsh "$base/zsh/hooks.zsh"
curl -fsSL -o ~/.config/ghostty/bin/ghostty-surface-theme.sh "$base/bin/ghostty-surface-theme.sh"
curl -fsSL -o ~/.config/ghostty/bin/ghostty-random-surface-theme.sh "$base/bin/ghostty-random-surface-theme.sh"
curl -fsSL -o ~/.config/ghostty/bin/ghostty-surface-shell.sh "$base/bin/ghostty-surface-shell.sh"
chmod +x ~/.config/ghostty/bin/*.sh
```

在远程 `~/.zshrc` 里加上：

```bash
[[ -f "$HOME/.config/ghostty/zsh/hooks.zsh" ]] && source "$HOME/.config/ghostty/zsh/hooks.zsh"
```
