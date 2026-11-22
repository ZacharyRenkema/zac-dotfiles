# ----- PATH/ENV -----
typeset -U path
path=($HOME/.local/bin $path)
export EDITOR=nano

# ----- History -----
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS SHARE_HISTORY

# ----- Options -----
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
# setopt PUSHD_SILENT
setopt NO_BEEP
setopt CORRECT
setopt INTERACTIVE_COMMENTS
setopt NUMERIC_GLOB_SORT

# ----- Completion -----
autoload -Uz compinit && compinit
eval "$(dircolors -b)"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# ----- Prompt (starship) -----
eval "$(starship init zsh)"


