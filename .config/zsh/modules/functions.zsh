nvim() {
	while command nvim "$@"; [ $? -eq 1 ]; do; done
}

# Ctrl-X Ctrl-R で zsh 設定を再読み込み
reload_zshrc() {
  source "$HOME/.config/zsh/.zshrc"
  zle reset-prompt
  zle -M "zshrc reloaded"
}
