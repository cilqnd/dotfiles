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

# 通知センター停止
# launchctl unload -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist

# Dock に標準で入っている全てのアプリを消す
defaults write com.apple.dock persistent-apps -array

# スクリーンセーバーを開始しない
defaults -currentHost write com.apple.screensaver idleTime -int 0

# デスクトップのアイコンを非表示
defaults write com.apple.finder CreateDesktop -boolean false

killall SystemUIServer
killall Finder

# 壁紙変更
# osascript -e 'tell application "Finder" to set desktop picture to POSIX file "/Library/Desktop Pictures/Solid Colors/Solid Gray Dark.png"'
