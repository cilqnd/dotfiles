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
  -i
  --ansi
  --border
  --cycle
  --exit-0
  --filepath-word
  --inline-info
  --no-sort
  --reverse
  --tiebreak=index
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

export FZF_PREVIEW_DIR_COMMAND="tree -aC -I .git"

export FZF_PREVIEW_COMMAND="([[ -d {} ]] && $FZF_PREVIEW_DIR_COMMAND {} | head -60) || ([[ -f {} ]] && $FZF_PREVIEW_FILE_COMMAND {} | head -60) || echo {} | head -60"

export FZF_PREVIEW_WINDOW="right:50%"

export FZF_PREVIEW_OPTION="
  --preview='$FZF_PREVIEW_COMMAND'
  --preview-window='$FZF_PREVIEW_WINDOW'
"

export FZF_BIND_OPTION="
  --bind='change:top'
  --bind='ctrl-g:top'
  --bind='ctrl-d:deselect-all'
  --bind='ctrl-r:toggle-sort'
  --bind='ctrl-s:toggle-all'
  --bind='ctrl-x:jump'
  --bind='ctrl-z:ignore'
  --bind='ctrl-]:replace-query'
  --bind='ctrl-/:toggle-preview+toggle-preview-wrap'
  --bind='down:page-down'
  --bind='up:page-up'
  --bind='shift-down:preview-page-down'
  --bind='shift-up:preview-page-up'
"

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

export FZF_CTRL_T_OPTS="
  $FZF_PREVIEW_OPTION
  --multi
  --prompt='File> '
  --bind='ctrl-l:abort+execute($EDITOR {} < /dev/tty > /dev/tty 2>&1)'
"

export FZF_ALT_C_OPTS="
  $FZF_PREVIEW_OPTION
  --prompt='Directory> '
"

export FZF_CTRL_R_OPTS="
  --prompt='History> '
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
"

export FZF_COMPLETION_OPTS="
  $FZF_PREVIEW_OPTION
  --multi
  --prompt='Completion> '
"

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
    pid=$(ps -f -u $UID | sed 1d | $(__fzfcmd) --multi --prompt="Kill> " | awk '{print $2}')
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
    local lsd=$(echo ".." && ls -Ap -I .git --color=never | grep '/$' | sed 's;/$;;')
    local dir="$(printf '%s\n' "${lsd[@]}" |
      $(__fzfcmd) --prompt="ChangeDirectory> " --reverse --preview-window="$FZF_PREVIEW_WINDOW" --preview="
        $FZF_PREVIEW_DIR_COMMAND {} | head -60
    ")"
    [[ ${#dir} != 0 ]] || return 0
    builtin cd "$dir" &> /dev/null
  done
}

fvim() {
  local file=$($(__fzfcmd) --preview="$FZF_PREVIEW_COMMAND" --preview-window="$FZF_PREVIEW_WINDOW")
  [[ -n $file ]] && ${EDITOR:-vim} $file
}

fb() {
  local cols sep google_history open
  cols=$(( COLUMNS / 3 ))
  sep='{::}'

  if [ "$(uname)" = "Darwin" ]; then
    google_history="$HOME/Library/Application Support/Google/Chrome/Default/History"
    open=open
  else
    google_history="$HOME/.config/google-chrome/Default/History"
    open=xdg-open
  fi
  cp -f "$google_history" /tmp/h
  sqlite3 -separator $sep /tmp/h \
    "select substr(title, 1, $cols), url
     from urls order by last_visit_time desc" |
  awk -F $sep '{printf "%-'$cols's  \x1b[36m%s\x1b[m\n", $1, $2}' |
  $(__fzfcmd) --multi --no-hscroll --prompt='ChromeHistory> ' | sed 's#.*\(https*://\)#\1#' | xargs $open > /dev/null 2> /dev/null
}

# fb() {
#   local cols sep
#   export cols=$(( COLUMNS / 3 ))
#   export sep='{::}'

#   cp -f ~/Library/Application\ Support/Google/Chrome/Default/History /tmp/h
#   sqlite3 -separator $sep /tmp/h \
#     "select title, url from urls order by last_visit_time desc" |
#   ruby -ne '
#     cols = ENV["cols"].to_i
#     title, url = $_.split(ENV["sep"])
#     len = 0
#     puts "\x1b[36m" + title.each_char.take_while { |e|
#       if len < cols
#         len += e =~ /\p{Han}|\p{Katakana}|\p{Hiragana}|\p{Hangul}/ ? 2 : 1
#       end
#     }.join + " " * (2 + cols - len) + "\x1b[m" + url' |
#   $(__fzfcmd) --multi --prompt='ChromeHistory> ' --no-hscroll |
#   sed 's#.*\(https*://\)#\1#' | xargs open
# }

fgrep() {
  read -r file line <<<$($(__rgcmd) '' | \
    $(__fzfcmd) \
      --prompt="Grep> " \
      --delimiter=":" --nth 3.. \
      --preview="bat --highlight-line {2} {1}" \
      --preview-window="right:50%:+{2}-10" | \
    awk -F: '{print $1, $2}' \
  )

  [[ -n $file ]] && ${EDITOR:-vim} $file +$line
}
