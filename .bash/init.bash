[ -z "$PS1" ] && return

[ -f $HOME/.inputrc ] && bind -f $HOME/.inputrc

[[ -t 0 ]] && stty -ixon

#eval "$(fasd --init auto)"

#[ -f $(brew --prefix)/etc/profile.d/z.sh ] && source $(brew --prefix)/etc/profile.d/z.sh

# FIXME
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# FIXME
if command -v pyenv 1>/dev/null 2>&1; then
    eval "$(pyenv init -)"
fi
