export FZF_DEFAULT_COLORS='--color=dark,hl:33,hl+:37,fg+:235,bg+:136,fg+:254,info:254,prompt:37,spinner:108,pointer:235,marker:235'
export FZF_DEFAULT_COMMAND='fd --type file --hidden --follow --exclude .git --color always'
export FZF_DEFAULT_OPTS="
    --height '40%'
    --extended --ansi --multi --reverse --inline-info --cycle
    --preview 'bat --color=always --style=header,grid --line-range :100 {}'
    $FZF_DEFAULT_COLORS
"
export FZF_LEGACY_KEYBINDINGS=0
export FZF_TMUX=1
export FZF_TMUX_HEIGHT='40%'
#export FZF_FIND_FILE_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

#export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
#export FZF_COMPLETION_TRIGGER='~~'
#export FZF_COMPLETION_OPTS='+c -x'
#export FZF_CTRL_T_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
#export FZF_CTRL_T_OPTS='--preview "bat --color=always --style=header,grid --line-range :100 {}"'
#export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
#export FZF_ALT_C_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
#export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"
