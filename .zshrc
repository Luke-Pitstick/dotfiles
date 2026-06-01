# Amazon Q pre block. Keep at the top of this file.
[[ -f "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh" ]] && builtin source "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh"

# ------------------------------------------------------------------------------
# ZINIT: Plugin Manager
# ------------------------------------------------------------------------------
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d "$ZINIT_HOME" ] && mkdir -p "$(dirname "$ZINIT_HOME")"
[ ! -d "$ZINIT_HOME/.git" ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# ------------------------------------------------------------------------------
# PLUGINS & SNIPPETS: Compiled for speed
# ------------------------------------------------------------------------------
zinit ice lucid wait'0'
zinit light zsh-users/zsh-syntax-highlighting
zinit light Aloxaf/fzf-tab
zinit ice atinit"zicompinit" lucid
zinit ice atinit"zicompinit" lucid
zinit light zsh-users/zsh-autosuggestions
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found
# ------------------------------------------------------------------------------
# COMPLETION: Optimized Initialization
# ------------------------------------------------------------------------------
if [ -s "${ZDOTDIR:-$HOME}/.zcompdump" ]; then
  compinit -i
else
  compinit -C
fi

# ------------------------------------------------------------------------------
# SHELL CONFIGURATION & HISTORY
# ------------------------------------------------------------------------------
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY EXTENDED_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_FIND_NO_DUPS \
  HIST_IGNORE_ALL_DUPS HIST_IGNORE_DUPS HIST_IGNORE_SPACE INC_APPEND_HISTORY SHARE_HISTORY

# ------------------------------------------------------------------------------
# ALIASES
# ------------------------------------------------------------------------------
alias ls='ls --color=auto'
alias vim='nvim'
alias c='clear'
alias clangc='clang++ -std=c++17 -stdlib=libc++'
alias python="python3"
alias r="radian"
alias spotify="spotify_player"
alias ff="fastfetch"
alias cat="bat"
alias ls="eza"
alias ll="eza -l"
alias cd="z"
alias grep="rg"
alias find="fd"
alias nanossh="ssh luke@192.168.0.56"
alias pissh="ssh luke@192.168.0.63"

# ------------------------------------------------------------------------------
# FRAMEWORK INITIALIZATION
# ------------------------------------------------------------------------------
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color=auto $realpath'
zstyle ':fzf-tab:complete:z:*' fzf-preview 'ls --color=auto $realpath'

eval "$(starship init zsh)"

if [ -f /opt/homebrew/opt/chruby/share/chruby/chruby.sh ]; then
  source /opt/homebrew/opt/chruby/share/chruby/chruby.sh
  source /opt/homebrew/opt/chruby/share/chruby/auto.sh
  chruby ruby-3.3.6
fi

# >>> ULTIMATE LAZY LOAD PYENV <<<
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
_lazy_load_pyenv() {
  # Use unalias for aliases
  unalias pyenv python pip

  # Use "command" to bypass the alias and prevent recursion
  eval "$(command pyenv init -)"

  # Execute the original command
  "$@"
}

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

alias pyenv='_lazy_load_pyenv pyenv'
alias python='_lazy_load_pyenv python'
alias pip='_lazy_load_pyenv pip'

# ------------------------------------------------------------------------------
# FINAL ITEMS
# ------------------------------------------------------------------------------
export PATH="$PATH:$HOME/.spicetify"
alias uninstall-spyder="$HOME/Library/spyder-6/uninstall-spyder.sh"

# Added by Windsurf
export PATH="$HOME/.codeium/windsurf/bin:$PATH"
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"
# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Suppress calcure parse errors - clear log before running
alias cal='> ~/.config/calcure/info.log; command calcure 2>/dev/null'

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=("$HOME/.juliaup/bin" $path)
export PATH

# <<< juliaup initialize <<<
export TERM=xterm-256color

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

alias claude-mem='bun "$HOME/.claude/plugins/marketplaces/thedotmack/plugin/scripts/worker-service.cjs"'

eval "$(zoxide init zsh)"
