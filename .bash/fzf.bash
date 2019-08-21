source $BASH_CONF/fzf-colors.bash

FZF_DEFAULT_COLORS=$ONEDARK
FZF_LEGACY_KEYBINDINGS=0

FZF_BASE_OPTS="--extended --ansi --multi --reverse --inline-info --cycle"
FZF_HEIGHT="--height 50%"

FZF_PREVIEW_FILE_COMMAND="bat --color=always --style=header,grid --line-range :100 {}"
FZF_PREVIEW_DIR_COMMAND="tree -C {}"

FZF_FIND_FILE_COMMAND='fd --type file --hidden --follow --exclude .git'
FZF_FIND_DIR_COMMAND='fd --type directory --hidden --follow --exclude .git'

FZF_DEFAULT_COMMAND=$FZF_FIND_FILE_COMMAND

FZF_DEFAULT_OPTS="
  $FZF_BASE_OPTS
  $FZF_DEFAULT_COLORS
  $FZF_HEIGHT
"

fzffile () {
  local file
  file=$(fzf --preview "$FZF_PREVIEW_FILE_COMMAND")
  ${EDITOR:-vim} "$file"
}

fzfdir () {
  local dir
  dir=$(${FZF_FIND_DIR_COMMAND} | fzf --preview "$FZF_PREVIEW_DIR_COMMAND")
  cd "$dir"
}

fzfhistory () {
  history | fzf --tac --tiebreak=index | perl -ne 'm/^\s*([0-9]+)/ and print "!$1"'
}
