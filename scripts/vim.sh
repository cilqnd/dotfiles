#!/usr/bin/env sh

vim -es -u vimrc -i NONE -c "PlugInstall" -c "qa"

nvim -es -u init.vim -i NONE -c "PlugInstall" -c "qa"
