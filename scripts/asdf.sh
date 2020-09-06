#!/usr/bin/env sh

# java
asdf plugin-add java
asdf install java openjdk-15
asdf global java openjdk-15

## reshim
asdf reshim java

# node
asdf plugin-add nodejs
${ASDF_DATA_DIR:=$HOME/.asdf}/plugins/nodejs/bin/import-release-team-keyring
asdf install nodejs 14.9.0
asdf global nodejs 14.9.0

## install packages
npm i -g yarn
yarn global add ts-node
yarn global add typescript

## reshim
asdf reshim nodejs

# python
asdf plugin-add python
asdf install python 3.8.5
asdf global python 3.8.5

## reshim
asdf reshim python
