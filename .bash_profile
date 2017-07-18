# read .bashrc
if [ -f ~/.bashrc ] ; then
. ~/.bashrc
fi

# init PATH
export PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/sbin

# display git branch
git_branch() {
  echo $(git branch 2>/dev/null | sed -ne "s/^\* \(.*\)$/\1/p")
}

# change PS1
PS1='\w \[\033[32m\]$(git_branch)\[\033[0m\]$ '

# Node
export PATH=/usr/local/opt/node@6/bin:$PATH

# Golang
export GOPATH=$HOME/Dev/go
export PATH=$GOPATH/bin:$PATH

# ls colors settings 
eval $(gdircolors ~/Dev/dircolors-solarized/dircolors.ansi-dark)
alias ls="gls --color=auto"
