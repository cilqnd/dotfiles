source $BASH_CONF/fzf-colors.bash

FZF_DEFAULT_COLORS=$ONEDARK

FZF_BASE_OPTS="\
  --margin 0,0% \
  --inline-info \
  --extended \
  --ansi \
  --reverse \
  --cycle \
  --exact \
  -i
"

FZF_HEIGHT="--height 50%"

export FZF_PREVIEW_FILE_COMMAND="bat --color=always --style=header,grid,numbers,changes --line-range :50"
export FZF_PREVIEW_DIR_COMMAND="tree -a -C"

export FZF_FIND_FILE_COMMAND="\
  fd \
    --type file \
    --ignore-case \
    --hidden \
    --ignore-file $XDG_CONFIG_HOME/git/.gitignore \
    --follow \
    --exclude .git
"

export FZF_FIND_DIR_COMMAND="\
  fd \
    --type directory \
    --ignore-case \
    --hidden \
    --ignore-file $XDG_CONFIG_HOME/git/.gitignore \
    --follow \
    --exclude .git
"

export FZF_GREP_COMMAND="\
  ag \
    --color \
    --color-path 0;38;5;015 \
    --color-line-number 0;38;5;255 \
    --color-match 0;38;5;069 \
    --hidden \
    --parallel \
    --noheading \
    --ignore-dir .git
"

export FZF_BIND="ctrl-j:down"

export FZF_DEFAULT_COMMAND=$FZF_FIND_FILE_COMMAND

export FZF_DEFAULT_OPTS="
  $FZF_BASE_OPTS
  $FZF_DEFAULT_COLORS
  $FZF_HEIGHT
"

# fzf file
_ff() {
  local file
  files=$(fzf-tmux --multi --exit-0 --select-1 --bind "$FZF_BIND" --preview "$FZF_PREVIEW_FILE_COMMAND {}")
  [[ -n $files ]] && echo "${EDITOR:-vim} $files"
}

# fzf dir
_fd() {
  local dir
  dir=$(eval $FZF_FIND_DIR_COMMAND |
      fzf-tmux --exit-0 --select-1 --bind "$FZF_BIND" \
        --preview "$FZF_PREVIEW_DIR_COMMAND {}") &&
    echo "cd $dir"
}

# fzf select file from anywhere
_ffa() {
  local file
  files=$(eval $FZF_FIND_FILE_COMMAND . "$HOME" |
    fzf-tmux --multi --exit-0 --select-1 --bind "$FZF_BIND" \
    --preview "$FZF_PREVIEW_FILE_COMMAND {}")
  [[ -n $files ]] && echo "${EDITOR:-vim} $files"
}

# fzf cd from anywhere
_fda() {
  local dir
  dir=$(eval $FZF_FIND_DIR_COMMAND . "$HOME" |
      fzf-tmux --exit-0 --select-1 --bind "$FZF_BIND" \
        --preview "$FZF_PREVIEW_DIR_COMMAND {}") &&
    echo "cd $dir"
}

# fzf history
_fh() {
  read -r cmd <<< $(history | fzf-tmux --tac --tiebreak=index --exit-0 --bind "$FZF_BIND" | awk '{$1=""; print $0}')
  echo "$cmd"
}

# fzf grep
_fg() {
  fzf_preview_option='echo {} | set $(awk -F: "{ print \$1,\$2 }") | bat --color=always --style=header,grid,numbers,changes --line-range ${2}: --highlight-line ${2} ${1}'

  read -r file line <<<"$($FZF_GREP_COMMAND . |
    fzf-tmux --delimiter=: --nth=2.. --exit-0 --select-1 --bind $FZF_BIND \
      --preview "$fzf_preview_option" |
      awk -F: '{print $1, $2}')"

  [[ -n $file ]] && echo "${EDITOR:-vim} $file +$line"
}

# fzf grep from anywhere
_fga() {
  fzf_preview_option='echo {} | set $(awk -F: "{ print \$1,\$2 }") | bat --color=always --style=header,grid,numbers,changes --line-range ${2}: --highlight-line ${2} ${1}'

  read -r file line <<<"$($FZF_GREP_COMMAND . $HOME |
    fzf-tmux --delimiter=: --nth=2.. --exit-0 --select-1 --bind $FZF_BIND \
      --preview "$fzf_preview_option" |
      awk -F: '{print $1, $2}')"

  [[ -n $file ]] && echo "${EDITOR:-vim} $file +$line"
}

# fzf ctags
_fc() {
  local line
  [ -e .tags ] &&
      line=$(awk 'BEGIN { FS="\t" } !/^!/ {print toupper($4)"\t"$1"\t"$2"\t"$3}' .tags |
        fzf-tmux --nth=1,2 --exit-0 --select-1 --bind "$FZF_BIND")

  [[ -n $line ]] &&
      echo "${EDITOR:-vim} $(cut -f3 <<< $line) -c 'silent tag $(cut -f2 <<< $line)'"
}
