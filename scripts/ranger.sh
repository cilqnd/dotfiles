#!/usr/bin/env sh

git clone https://github.com/alexanderjeurissen/ranger_devicons $XDG_CONFIG_HOME/ranger/plugins/ranger_devicons
cd $XDG_CONFIG_HOME/ranger/plugins/ranger_devicons
make install
cd -
