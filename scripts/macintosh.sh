#!/usr/bin/env sh

# キー入力速度変更
defaults write -g InitialKeyRepeat -int 12
defaults write -g KeyRepeat -int 1

# スクリーンショットの保存先を変更
defaults write com.apple.screencapture location ~/Pictures/

# メニューバーを自動的に隠す
defaults write -globalDomain _HIHideMenuBar -bool true

# Dockを自動的に隠す
defaults write com.apple.dock autohide -bool true

# 隠しファイルを表示する
defaults write com.apple.finder AppleShowAllFiles -boolean true

# 通知センター無効
# launchctl unload -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist
# 通知センター有効
# launchctl load -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist

# Dock に標準で入っている全てのアプリを消す
defaults write com.apple.dock persistent-apps -array

# スクリーンセーバーを開始しない
defaults -currentHost write com.apple.screensaver idleTime -int 0

# デスクトップのアイコンを非表示
defaults write com.apple.finder CreateDesktop -boolean false

# 壁紙変更
osascript -e 'tell application "Finder" to set desktop picture to POSIX file "/Library/Desktop Pictures/Solid Colors/Black.png"'

# スクリーンセイバー無効
defaults write com.apple.screensaver idleTime -int 0
defaults -currentHost write com.apple.screensaver idleTime -int 0

# network上に.DS_Store作らない
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# 通知5秒間表示
defaults write com.apple.notificationcenterui bannerTime -int 5

############## Disable animations when switching spaces #########################
## defaults write com.apple.dock expose-animation-duration -int 0; killall Dock
## defaults delete com.apple.dock expose-animation-duration; killall Dock

##################################################################################

## Don't reorder Spaces based on most recent use
#defaults write com.apple.dock "mru-spaces" -bool "false" && killall Dock

## Autohide the Dock when the mouse is out
#defaults write com.apple.dock "autohide" -bool "true" && killall Dock

## Disable Bouncing dock icons
#defaults write com.apple.dock no-bouncing -bool True

## Disable the “Are you sure you want to open this application?” dialog
#defaults write com.apple.LaunchServices LSQuarantine -bool false

## Set a blazingly fast keyboard repeat rate
#defaults write NSGlobalDomain KeyRepeat -int 1
#defaults write NSGlobalDomain InitialKeyRepeat -int 10

## Finder: show path bar
#defaults write com.apple.finder ShowPathbar -bool true


## When performing a search, search the current folder by default
#defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

## Keep folders on top when sorting by name
#defaults write com.apple.finder _FXSortFoldersFirst -bool true

## Speed up Mission Control animations
#defaults write com.apple.dock expose-animation-duration -float 0.1

## Don’t automatically rearrange Spaces based on most recent use
#defaults write com.apple.dock mru-spaces -bool false

## Automatically hide and show the Dock
#defaults write com.apple.dock autohide -bool true

## Privacy: don’t send search queries to Apple
#defaults write com.apple.Safari UniversalSearchEnabled -bool false
#defaults write com.apple.Safari SuppressSearchSuggestions -bool true

killall SystemUIServer
killall NotificationCenter
killall Finder
