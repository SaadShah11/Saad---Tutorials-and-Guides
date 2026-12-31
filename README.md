# 📚 Saad's Dev Tutorials

A personal collection of setup guides and tutorials for development tools and configurations.

## 🗂️ Available Guides

Follow them in order on a new machine.

| Step | 🍎 macOS | 🪟 Windows | 🐧 Linux (Ubuntu / Debian) |
|------|----------|-----------|----------------------------|
| 1 | [Homebrew](mac/homebrew.html) | [Winget](windows/winget.html) | [APT Packages](linux/apt.html) |
| 2 | [Git with Multiple Accounts](mac/git.html) | [Git with Multiple Accounts](windows/git.html) | [Git with Multiple Accounts](linux/git.html) |
| 3 | [Zsh and Oh My Zsh](mac/zsh.html) | [Terminal Setup](windows/terminal.html) | [Zsh and Oh My Zsh](linux/zsh.html) |
| 4 | [Node.js](mac/node.html) | [Node.js](windows/node.html) | [Node.js](linux/node.html) |
| 5 | [Tmux](mac/tmux.html) | [WezTerm](windows/wezterm.html) | [Tmux](linux/tmux.html) |
| 6 | [WezTerm](mac/wezterm.html) | Tmux: use WSL with the Linux guide | [WezTerm](linux/wezterm.html) |

## ⚙️ My Configs

The actual files I use. The guides link them into place.

| File | Used by |
|------|---------|
| [configs/zsh/.zshrc](configs/zsh/.zshrc) | Zsh guides |
| [configs/zsh/.p10k.zsh](configs/zsh/.p10k.zsh) | Zsh guides (prompt style) |
| [configs/tmux/.tmux.conf](configs/tmux/.tmux.conf) | Tmux guides |
| [configs/wezterm/](configs/wezterm/) | WezTerm guides (config and background) |

This repo is public: keep secrets in `~/.zshrc.local`, never in these files.

## 📁 Structure

```
index.html      # pick an operating system
assets/         # shared style and script
mac/            # macOS guides
windows/        # Windows guides
linux/          # Linux guides
configs/        # my config files (zsh, tmux, wezterm)
```

## 🌐 Live Site

**[View Tutorials →](https://saadshah11.github.io/Saad---Tutorials-and-Guides/)**

## 🛠️ Tech Stack

- Pure HTML & CSS
- No build tools required
- Hosted on GitHub Pages

---

<p align="center">
  <em>Made for personal reference • Feel free to fork!</em>
</p>

