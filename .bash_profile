# read .bashrc

if [ -f ~/.bashrc ] ; then
. ~/.bashrc
fi


# init PATH

export PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/sbin


# display git branch

git_branch() {
  echo $(git branch 2>/dev/null | sed -ne "s/^\* \(.*\)$/\1 /p")
}


# change PS1

PS1='\w $([ \j -gt 0 ] && echo "[\j] ")\[\033[32m\]$(git_branch)\[\033[0m\]> ' # ジョブの数とgitのブランチを表示


# Node

export PATH=/usr/local/opt/node@6/bin:$PATH


# Golang

export GOPATH=/Users/$USER/Dev/go
export PATH=$GOPATH/bin:$PATH


# Java

export JAVA_HOME=`/usr/libexec/java_home -v 1.8`


# Maven

export M2_HOME=/usr/local/opt/maven
export PATH=$PATH:$M2_HOME/bin


# ls colors settings

eval $(gdircolors ~/Dev/dircolors-solarized/dircolors.ansi-dark)
alias ls="gls --color=auto"


# sqlite3

export PATH=/usr/local/opt/sqlite/bin:$PATH


# history settings

HISTSIZE=10000 # 10000件記録
HISTFILESIZE=10000
HISTIGNORE=?:??:???:history*:exit # 記録しないコマンド
HISTTIMEFORMAT='%Y/%m/%d %H:%M:%S ' # コマンドの日時を記録
export HISTCONTROL=ignoreboth # 記録するコマンドを重複させない。コマンドの先頭にスペースを置くことで記録しない。


# unlock screenlock

stty stop undef # Ctrl-sで前方検索できるように


# gcloud

GCLOUDSDK=/usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk
source $GCLOUDSDK/completion.bash.inc
source $GCLOUDSDK/path.bash.inc
export PATH=$PATH:$GCLOUDSDK/platform/google_appengine


# fzf

#export FZF_TMUX=1
#export FZF_TMUX_HEIGHT="80%"
export FZF_DEFAULT_OPTS='--height 60% --reverse --ansi --tac'

export FZF_CTRL_T_OPTS="--select-1 --exit-0 --preview '(highlight -O ansi -l {} 2> /dev/null || cat {} || tree -C {}) 2> /dev/null | head -200'"
export FZF_CTRL_R_OPTS="--sort --exact --preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"
