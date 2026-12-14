# Environment & PATH
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less -RF"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

typeset -U path
path=(
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  "$HOME/.pixi/bin"
  $path
)
export PATH

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

# Shell ergonomics
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS
setopt EXTENDED_GLOB

# Completions
fpath=(/usr/share/zsh/site-functions $fpath)
autoload -Uz compinit
compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zcompdump"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Keybindings (Emacs-style in shell + standard navigation keys)
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Modern CLI aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --git --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias lt='eza --tree --level=2 --icons'
alias cat='bat --paging=never'
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias lg='lazygit'
alias ld='lazydocker'
alias ta='tmux attach || tmux new -s main'

# Antigravity CLI shortcuts
alias a='agy'
alias ac='agy -c'
alias ap='agy --mode plan'
alias aa='agy --mode accept-edits'
alias ask='agy -p'

# Open Antigravity in a side-by-side tmux pane (or directly if outside tmux)
agyt() {
  if [[ -n "${TMUX:-}" ]]; then
    tmux split-window -h -c "$PWD" agy "$@"
  else
    agy "$@"
  fi
}

# EndeavourOS / Arch maintenance shortcuts
alias update='eos-update --yay'
alias mirrors='eos-rankmirrors'
alias snaps='sudo snapper -c root list'

# Smart Zed launcher: `zed <project>` resolves ~/Projects/<project>, while still supporting local paths/flags
unalias zed 2>/dev/null
function zed {
  if (( $# >= 1 )) && [[ "$1" != -* && "$1" != /* && "$1" != .* && ! -e "$1" && -d "$HOME/Projects/$1" ]]; then
    command zeditor "$HOME/Projects/$1" "${@:2}"
  else
    command zeditor "$@"
  fi
}

_zed() {
  local -a projects
  if [[ -d "$HOME/Projects" ]]; then
    projects=("$HOME/Projects"/*(N/:t))
  fi
  _alternative \
    'projects:project in ~/Projects:compadd -a projects' \
    'files:local path:_files'
}
compdef _zed zed

# Yazi wrapper: press 'q' to cd into the last visited directory ('Q' to quit without cd)
y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

cleanup-orphans() {
  local orphans
  orphans=("${(@f)$(pacman -Qtdq 2>/dev/null)}")
  if (( ${#orphans[@]} == 0 )) || [[ -z "${orphans[1]}" ]]; then
    echo "No orphan packages to remove."
  else
    sudo pacman -Rns "${orphans[@]}"
  fi
}

# fzf defaults
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --strip-cwd-prefix --hidden --follow --exclude .git'

# Tool integrations
command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v mise >/dev/null && eval "$(mise activate zsh)"
command -v pixi >/dev/null && eval "$(pixi completion --shell zsh)"
command -v direnv >/dev/null && eval "$(direnv hook zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)"

# Zsh plugins (keep syntax-highlighting last)
[[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
