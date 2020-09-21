# Setup fzf
# ---------
if [[ ! "$PATH" == */usr/local/opt/fzf/bin* ]]; then
  export PATH="${PATH:+${PATH}:}/usr/local/opt/fzf/bin"
fi

# Auto-completion
# ---------------
[[ $- == *i* ]] && source "/usr/local/opt/fzf/shell/completion.bash" 2> /dev/null

# Key bindings
# ------------
source "/usr/local/opt/fzf/shell/key-bindings.bash"

# user
export FZF_TMUX=1
export FZF_TMUX_OPTS='-p'

FZF_COLOR_VIM="
  --color=bg+:0,border:0,spinner:4,hl:4,header:8,info:4,pointer:4,marker:4,prompt:4,hl+:4
"

export FZF_DEFAULT_COLOR="$FZF_COLOR_VIM"

export FZF_BASE_OPTS="
  --ansi
  --cycle
  --exit-0
  --extended
  --inline-info
  --reverse
  --select-1
  -i
"

export FZF_FIND_FILE_COMMAND="
  fd \
    --type file \
    --ignore-case \
    --hidden \
    --ignore-file $XDG_CONFIG_HOME/git/.gitignore \
    --follow \
    --exclude .git
"

export FZF_FIND_DIR_COMMAND="
  fd \
    --type directory \
    --ignore-case \
    --hidden \
    --ignore-file $XDG_CONFIG_HOME/git/.gitignore \
    --follow \
    --exclude .git
"

# export FZF_GREP_COMMAND="
#   rg \
#     --column \
#     --line-number \
#     --no-heading \
#     --ignore-file=$XDG_CONFIG_HOME/git/.gitignore
# "

# export FZF_GREP_COMMAND="
#   ag \
#     --color \
#     --color-path 0;38;5;015 \
#     --color-line-number 0;38;5;255 \
#     --color-match 0;38;5;069 \
#     --hidden \
#     --parallel \
#     --noheading \
#     --ignore-dir .git
# "


export FZF_HEIGHT="--height='99%'"

export FZF_PREVIEW_FILE_COMMAND="bat"

export FZF_PREVIEW_DIR_COMMAND="tree -aC"

export FZF_PREVIEW_COMMAND="([[ -d {} ]] && $FZF_PREVIEW_DIR_COMMAND {}) || ([[ -f {} ]] && $FZF_PREVIEW_FILE_COMMAND {}) || echo {}"

export FZF_PREVIEW_OPTION="--preview='$FZF_PREVIEW_COMMAND'"

export FZF_BIND_OPTION="--bind='ctrl-s:toggle-all'"

export FZF_DEFAULT_COMMAND="$FZF_FIND_FILE_COMMAND"

export FZF_DEFAULT_OPTS="
  $FZF_DEFAULT_COLOR
  $FZF_BASE_OPTS
  $FZF_HEIGHT
  $FZF_BIND_OPTION
"

export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

export FZF_CTRL_T_OPTS="$FZF_PREVIEW_OPTION --multi"

export FZF_ALT_C_COMMAND="$FZF_FIND_DIR_COMMAND"

export FZF_ALT_C_OPTS="$FZF_PREVIEW_OPTION"

export FZF_CTRL_R_OPTS=""

# export FZF_COMPLETION_TRIGGER=""

export FZF_COMPLETION_OPTS=""

# fzfが設定したC-rのバインディングをデフォルトの機能に戻す
if is_interactive_shell; then
  _fzf_setup_completion path mpv stig t tig v
  _fzf_setup_completion dir r ranger

  bind -m emacs-standard '"\C-r": reverse-search-history'
  bind -m vi-command '"\C-r": reverse-search-history'
  bind -m vi-insert '"\C-r": reverse-search-history'
fi
