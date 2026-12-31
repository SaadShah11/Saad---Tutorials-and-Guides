# Saad's Zsh config, for macOS and Linux.
# This file is in a public repo. Put secrets and machine-only settings
# in ~/.zshrc.local instead (loaded at the bottom).

# Powerlevel10k instant prompt. Keep this near the top.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ---------- Oh My Zsh ----------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git sudo extract)
[[ "$OSTYPE" == darwin* ]] && plugins+=(macos)
# Order matters: fzf-tab goes before the two plugins after it
plugins+=(fzf fzf-tab zsh-autosuggestions zsh-syntax-highlighting)

source "$ZSH/oh-my-zsh.sh"

# ---------- Environment ----------
export LANG=en_US.UTF-8
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nano'
fi

# ---------- Tools (each is skipped if not installed) ----------
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

# NVM: Homebrew location on macOS, ~/.nvm on Linux
export NVM_DIR="$HOME/.nvm"
if [[ -n "$HOMEBREW_PREFIX" && -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ]]; then
  source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
  [[ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ]] && source "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm"
elif [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
fi

# Conda
if [[ -x "$HOME/miniconda3/bin/conda" ]]; then
  eval "$("$HOME/miniconda3/bin/conda" shell.zsh hook 2>/dev/null)"
fi

# ---------- Aliases ----------
if (( $+commands[eza] )); then
  alias ls="eza --icons"
  alias ll="eza -lah --icons --git"
  alias lt="eza --tree --icons"
fi

# Ubuntu and Debian name these batcat and fdfind
if (( $+commands[bat] )); then
  alias cat="bat"
elif (( $+commands[batcat] )); then
  alias bat="batcat"
  alias cat="batcat"
fi
(( $+commands[fdfind] )) && alias fd="fdfind"

alias c="clear"
alias zshconfig="nano ~/.zshrc"
alias ohmyzsh="cd ~/.oh-my-zsh"

# ---------- Machine-only settings and secrets ----------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# To change the prompt, run `p10k configure` or edit ~/.p10k.zsh
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
