git clone https://github.com/bigH/git-fuzzy.git $HOME/Dev/git-fuzzy ; \
  cd $HOME/Dev/git-fuzzy ; \
  ln -sfnv $HOME/Dev/git-fuzzy/bin/git-fuzzy $HOME/bin ; \
  cd - ; \
  exec $SHELL -l
