autoload -Uz compinit
compinit

autoload bashcompinit && bashcompinit

# 大文字小文字を無視して補完
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# 補完候補を選択しやすくする
zstyle ':completion:*' menu select
