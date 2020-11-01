__rgcmd() {
  echo "rg --line-number --no-heading --trim --ignore-file=$XDG_CONFIG_HOME/git/.gitignore"
}

export RGCMD="$(__rgcmd)"
