#!/usr/bin/env sh

mkdir $XDG_CACHE_HOME/skk-cli

# make SKK-JISYO.total
git clone https://github.com/eidera/skktools.git $HOME/Dev/skktools ; \
  cd $HOME/Dev/skktools ; \
  make ; \
  cp contents/SKK-JISYO.L $XDG_CONFIG_HOME/skk-cli/SKK-JISYO.total ; \
  cd -

# install yaskkserv2
git clone https://github.com/wachikun/yaskkserv2.git $HOME/Dev/yaskkserv2 ; \
  cd $HOME/Dev/yaskkserv2 ; \
  cargo build --release ; \
  cp -av target/release/yaskkserv2 $HOME/bin ; \
  cp -av target/release/yaskkserv2_make_dictionary $HOME/bin ; \
  cd - ; \
  exec $SHELL -l ; \
  yaskkserv2_make_dictionary --dictionary-filename=$XDG_CONFIG_HOME/skk-cli/dictionary.yaskkserv2 $XDG_CONFIG_HOME/skk-cli/SKK-JISYO.total

# aquaskk
ln -sfnv $XDG_CONFIG_HOME/aquaskk/keymap.conf $HOME/Library/Application\ Support/AquaSKK/keymap.conf
