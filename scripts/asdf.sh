#!/usr/bin/env sh

# # golang
# asdf plugin-add golang
# asdf install golang 1.15.1
# asdf global golang 1.15.1
# 
# # install packages
# go get -u -v github.com/arl/gitmux
# 
# asdf reshim golang
brew install arl/arl/gitmux

# java
asdf plugin-add java
asdf install java openjdk-15
asdf global java openjdk-15

asdf reshim java

# node
asdf plugin-add nodejs
asdf install nodejs 12.20.0
asdf global nodejs 12.20.0

## install packages
npm i -g yarn
yarn global add ts-node
yarn global add typescript

asdf reshim nodejs

# php

# python
asdf plugin-add python
asdf install python 3.8.5
asdf global python 3.8.5

asdf reshim python

# ruby
asdf plugin-add ruby
asdf install ruby 2.7.1
asdf global ruby 2.7.1

asdf reshim ruby

# rust
asdf plugin-add rust https://github.com/asdf-community/asdf-rust.git
asdf install rust 1.46.0
asdf global rust 1.46.0

# packages
cargo install thumbs

asdf reshim rust
