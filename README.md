# dotfiles

# ユーザー名は、別の管理者アカウントを用意し、それにログインしてから、変更したいアカウントのユーザー名を変更できる

# トラックパッドでタップでクリックに

# トラックパッドで 3 本指でドラッグできるように。アクセシビリティから

# 調べるを 3 本指でできるように

# homebrew をインストール

/bin/bash -c "$(curl -fsSL <https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh>)"

# .zshprofile に必要なパス追記して source .zshprofile

# deno は skkeleton で必要

brew install ranger tig neovim deno alacritty
brew install google-chrome aquaskk
brew install homebrew/cask-fonts/font-hasklug-nerd-font

# yabai, skhd

brew install koekeishiya/formulae/yabai koekeishiya/formulae/skhd
yabai --start-service
skhd --start-service

# sudo visudo -f /private/etc/sudoers.d/yabai のくだりやる

csrutil desable

# して再起動

sudo nvram boot-args=-arm64e_preview_abi

# して再起動

yabai --stop-service
sudo yabai --install-service && sudo yabai --load-sa

# dotfiles を clone

mkdir Dev
cd Dev

## ssh 設定

ssh-keygen -t ed25519 -C "<your-email@example.com>"

## パスフレーズは空で

ssh-add --apple-use-keychain ~/.ssh/id_ed25519

## github の ssh 設定して疎通確認

ssh -T github.com

## clone

git clone <git@github.com>:cilqnd/dotfiles.git

# シンボリックリンク作成

ln -fns ~/Dev/dotfiles/.config ~/.config
ln -fns ~/Dev/dotfiles/.config/hammerspoon ~/.hammerspoon
ln -fns ~/Dev/dotfiles/.zshenv ~/.zshenv

# skk 辞書用意

git clone <https://github.com/skk-dev/dict.git> ~/Dev/dict

# aquaskk の sticky shift 設定

ln -sfnv $XDG_CONFIG_HOME/aquaskk/keymap.conf $HOME/Library/Application\ Support/AquaSKK/keymap.conf

# spacebar を起動するためには rosetta が必要

softwareupdate --install-rosetta
brew install cmacrae/formulae/spacebar
brw services start spacebar

# asdf

brew install ranger tig asdf neovim deno alacritty
asdf plugin add nodejs <https://github.com/asdf-vm/asdf-nodejs.git>
asdf install nodejs latest
asdf global nodejs latest

# zsh

ln -fnsv ./Dev/dotfiles/.zshenv ~/.zshenv

# simple-bar

brew install ubersicht
git clone <https://github.com/Jean-Tinland/simple-bar> $HOME/Library/Application\ Support/Übersicht/widgets/simple-bar
ln -s ./.config/simplebar/.simplebarrc $HOME/.simplebarrc

# ubersicht を手動で起動

simple-bar の設定を開き、yabai の path を which で確認できるものに変更 (/opt/homebrew/bin/yabai)

# git diff

brew install git-delta

# tig diff brew で git をインストールするとちゃんと動作する

brew install git

# skhd の tab 移動で使用する

brew install jq

# 検索で使用する。ripgrep は neovim でも使用する

brew install ripgrep fd

# tmux

brew install tmux
alacritty の term は alacritty で。xterm-256 の場合はファイルを生成する必要がある。
zsh で TERM 設定しない。

```tmux の設定
set-option -g default-terminal "screen-256color"
set-option -ga terminal-overrides ",$TERM:Tc"
```

# tpm
git clone https://github.com/tmux-plugins/tpm $XDG_DATA_HOME/tmux/plugins/tpm

# true color 対応できてるか確認

`curl -s https://gist.githubusercontent.com/lifepillar/09a44b8cf0f9397465614e622979107f/raw/24-bit-color.sh | bash`

# gitmux
brew install arl/arl/gitmux


