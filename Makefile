init:
	ln -sfnv $(abspath .vimrc) $(HOME)/.vimrc
	ln -sfnv $(abspath .bashrc) $(HOME)/.bashrc
	ln -sfnv $(abspath .bash_profile) $(HOME)/.bash_profile
	ln -sfnv $(abspath .inputrc) $(HOME)/.inputrc
	ln -sfnv $(abspath .tmux.conf) $(HOME)/.tmux.conf
	ln -sfnv $(abspath .ctags.d/) $(HOME)/.ctags.d
	ln -sfnv $(abspath .gitconfig) $(HOME)/.gitconfig
	ln -sfnv $(abspath .gitignore) $(HOME)/.gitignore
