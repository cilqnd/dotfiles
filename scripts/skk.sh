#!/usr/bin/env sh

cd $XDG_CONFIG_HOME/.config/skk-cli ; \
  curl -fLO http://openlab.jp/skk/dic/SKK-JISYO.L.gz ; \
  gzip -d SKK-JISYO.L.gz ; \
  cd -

# install yaskkserv2
git clone https://github.com/wachikun/yaskkserv2.git $HOME/Dev/yaskkserv2 ; \
  cd $HOME/Dev/yaskkserv2 ; \
  cargo build --release ; \
  cp -av target/release/yaskkserv2 $HOME/bin ; \
  cp -av target/release/yaskkserv2_make_dictionary $HOME/bin ; \
  cd - ; \
  exec $SHELL -l ; \
  yaskkserv2_make_dictionary --dictionary-filename=/tmp/dictionary.yaskkserv2 .config/skk-cli/SKK-JISYO.L
