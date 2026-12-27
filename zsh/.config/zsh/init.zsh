# ----- PATH/ENV -----
typeset -U path
path=($HOME/.local/bin $path)
export EDITOR=nano
export LESS='-R'
export EZA_COLORS="da=90:uu=90:gu=90"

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
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches --%f'
zstyle ':completion:*' completer _extensions _complete _approximate
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zsh/zcompcache

# ----- Aliases -----
alias ls='ls --color=auto'
alias ll='eza -la --git --group-directories-first'
alias la='eza -a --group-directories-first'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'
alias gs='git status'
alias code='code --ozone-platform=wayland'

# ----- KARURA mode -----
[[ -n $KARURA_MODE && -f ~/.config/zsh/karura.zsh ]] && source ~/.config/zsh/karura.zsh

# ----- Plugins -----
source /usr/share/doc/fzf/examples/key-bindings.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh


# ----- Prompt (starship) -----
eval "$(starship init zsh)"

# ----- Key bindings (vi mode) -----
bindkey -v
KEYTIMEOUT=1
unsetopt FLOW_CONTROL

# Insert mode: keep the handiest Emacs keys
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^R' history-incremental-search-backward
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-kill-word
bindkey -M viins '^[[1;5D' backward-word
bindkey -M viins '^[[1;5C' forward-word
bindkey -M viins '^[[3;5~' kill-word

# Home, End, Delete in both modes, both key forms
for km in viins vicmd; do
  bindkey -M $km '^[[H' beginning-of-line
  bindkey -M $km '^[OH' beginning-of-line
  bindkey -M $km '^[[F' end-of-line
  bindkey -M $km '^[OF' end-of-line
  bindkey -M $km '^[[3~' delete-char
done

# History search: Up/Down in Insert, k/j in Normal
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M viins '^[OA' up-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M viins '^[OB' down-line-or-beginning-search
bindkey -M vicmd 'k' up-line-or-beginning-search
bindkey -M vicmd 'j' down-line-or-beginning-search

# Edit the command in $EDITOR, Shift+Tab back through completions
autoload -U edit-command-line
zle -N edit-command-line
bindkey -M viins '^X^E' edit-command-line
bindkey -M viins '^[[Z' reverse-menu-complete

# Text objects for quotes and brackets: ci" da( yi{
autoload -U select-quoted select-bracketed
zle -N select-quoted
zle -N select-bracketed
for km in viopp visual; do
  for c in {a,i}{\',\",\`}; do
    bindkey -M $km $c select-quoted
  done
  for c in {a,i}${(s..)^:-'()[]{}<>bB'}; do
    bindkey -M $km $c select-bracketed
  done
done

# ----- Greeting -----
if [[ -n $KITTY_WINDOW_ID ]]; then
  if [[ -n $KARURA_MODE ]]; then
    fastfetch -c ~/.config/fastfetch/karura.jsonc
  else
    fastfetch
  fi
fi

# ----- Syntax Highlighting (remember to keep this last) -----
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_STYLES[comment]='fg=8'
