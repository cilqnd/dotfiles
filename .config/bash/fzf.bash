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

export FZF_TMUX_OPTS='-p80%'

FZF_COLOR_VIM="
  --color=bg+:0,border:0,spinner:4,hl:4,header:8,info:4,pointer:4,marker:4,prompt:4,hl+:4
"

export FZF_DEFAULT_COLOR="$FZF_COLOR_VIM"

FZF_DATA_PATH="${XDG_DATA_HOME}/fzf"

[ -d $FZF_DATA_PATH ] || mkdir -p $FZF_DATA_PATH

export FZF_HISTORY_OPTION="
  --history='${FZF_DATA_PATH}/history'
  --history-size=100000
"

export FZF_BASE_OPTS="
  --ansi
  --cycle
  --exit-0
  --filepath-word
  --inline-info
  --no-sort
  --reverse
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

export FZF_HEIGHT="--height='99%'"

export FZF_PREVIEW_FILE_COMMAND="bat"

export FZF_PREVIEW_DIR_COMMAND="tree -aC"

export FZF_PREVIEW_COMMAND="([[ -d {} ]] && $FZF_PREVIEW_DIR_COMMAND {} | head -60) || ([[ -f {} ]] && $FZF_PREVIEW_FILE_COMMAND {} | head -60) || echo {} | head -60"

export FZF_PREVIEW_WINDOW="right:50%:wrap"

export FZF_PREVIEW_OPTION="
  --preview='$FZF_PREVIEW_COMMAND'
  --preview-window='$FZF_PREVIEW_WINDOW'
"

export FZF_BIND_OPTION="--bind='ctrl-d:deselect-all,ctrl-g:top,ctrl-s:toggle-all,ctrl-/:toggle-preview,ctrl-r:toggle-sort'"

export FZF_DEFAULT_COMMAND="$FZF_FIND_FILE_COMMAND"

export FZF_DEFAULT_OPTS="
  $FZF_DEFAULT_COLOR
  $FZF_BASE_OPTS
  $FZF_HEIGHT
  $FZF_BIND_OPTION
  $FZF_HISTORY_OPTION
"

export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="$FZF_FIND_DIR_COMMAND"

export FZF_CTRL_T_OPTS="$FZF_PREVIEW_OPTION --multi"
export FZF_ALT_C_OPTS="$FZF_PREVIEW_OPTION"
export FZF_COMPLETION_OPTS="$FZF_PREVIEW_OPTION --multi"

export FZFCMD="$(__fzfcmd)"

if is_interactive_shell; then
  _fzf_setup_completion path mpv stig t tig v
  _fzf_setup_completion dir r ranger

  # fzfが設定したC-rのバインディングをデフォルトの機能に戻す
  bind -m emacs-standard '"\C-r": reverse-search-history'
  bind -m vi-command '"\C-r": reverse-search-history'
  bind -m vi-insert '"\C-r": reverse-search-history'

  bind -m emacs-standard '"\C-t": transpose-chars'
  bind -m vi-command '"\C-t": transpose-chars'
  bind -m vi-insert '"\C-t": transpose-chars'

  bind -m emacs-standard '"\ec": capitalize-word'
  bind -m vi-command '"\ec": capitalize-word'
  bind -m vi-insert '"\ec": capitalize-word'
fi

fkill() {
  local pid
  if [ "$UID" != "0" ]; then
    pid=$(ps -f -u $UID | sed 1d | $(__fzfcmd) -m | awk '{print $2}')
  else
    pid=$(ps -ef | sed 1d | $(__fzfcmd) -m | awk '{print $2}')
  fi

  if [ "x$pid" != "x" ]
  then
    echo $pid | xargs kill -${1:-9}
  fi
}

fcd() {
  if [[ "$#" != 0 ]]; then
    builtin cd "$@";
    return
  fi

  while true; do
    local lsd=$(echo ".." && ls -Ap | grep '/$' | sed 's;/$;;')
    local dir="$(printf '%s\n' "${lsd[@]}" |
      $(__fzfcmd) --reverse --preview-window="$FZF_PREVIEW_WINDOW" --preview '
        __cd_nxt="$(echo {})";
        __cd_path="$(echo $(pwd)/${__cd_nxt} | sed "s;//;/;")";
        echo $__cd_path;
        echo;
        ls -Ap --color=always "${__cd_path}";
    ')"
    [[ ${#dir} != 0 ]] || return 0
    builtin cd "$dir" &> /dev/null
  done
}

fgrep() {
  read -r file line <<<$(rg --column --line-number --no-heading --ignore-file=$XDG_CONFIG_HOME/git/.gitignore . | \
    $(__fzfcmd) --delimiter : --nth 4.. | \
    awk -F: '{print $1, $2}')

  [[ -n $file ]] && ${EDITOR:-vim} $file +$line
}
