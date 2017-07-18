# init PATH
export PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/sbin

# Node
export PATH=/usr/local/opt/node@6/bin:$PATH

# Golang
export GOPATH=$HOME/Dev/go
export PATH=$GOPATH/bin:$PATH

# ls colors settings 
eval $(gdircolors ~/Dev/dircolors-solarized/dircolors.ansi-dark)
alias ls="gls --color=auto"
