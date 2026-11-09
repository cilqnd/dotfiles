#!/usr/bin/env sh
set -eu

if [ "$(uname -s)" != "Darwin" ]; then
  printf 'Error: macOS 専用のスクリプトです。\n' >&2
  exit 1
fi

# キーリピートの開始待ち時間と繰り返し速度
defaults write -g InitialKeyRepeat -int 12
defaults write -g KeyRepeat -int 1

# 内蔵・外付けトラックパッドのジェスチャー
for domain in com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad; do
  # タップでクリック
  defaults write "$domain" Clicking -bool true
  # 3 本指でドラッグ
  defaults write "$domain" TrackpadThreeFingerDrag -bool true
  # 3 本指のタップで「調べる」とデータ検出
  defaults write "$domain" TrackpadThreeFingerTapGesture -int 2
done
defaults -currentHost write -g com.apple.mouse.tapBehavior -int 1

# yabai 用にディスプレイごとに個別の操作スペースを有効にする
# false は、単一の操作スペースが複数ディスプレイにまたがらないことを表す
defaults write com.apple.spaces spans-displays -bool false

# スクリーンショットの保存先
mkdir -p "$HOME/Pictures"
defaults write com.apple.screencapture location -string "$HOME/Pictures"

# メニューバーと Dock を自動的に隠す
defaults write -g _HIHideMenuBar -bool true
defaults write com.apple.dock autohide -bool true

# メニューバーの時計をデジタル表示にし、秒数を表示する
defaults write com.apple.menuextra.clock IsAnalog -bool false
defaults write com.apple.menuextra.clock ShowSeconds -bool true

# メニューバーに天気を表示する（対応する macOS でのみ有効）
# OS によって反映されない場合は、システム設定の「メニューバー」で設定する
defaults write com.apple.weather.menu "NSStatusItem Visible Item-0" -bool true

# Spaces を使用状況に応じて自動的に並べ替えない
defaults write com.apple.dock mru-spaces -bool false

# 隠しファイルを表示する
defaults write com.apple.finder AppleShowAllFiles -bool true

# ファイルの拡張子を常に表示する
defaults write -g AppleShowAllExtensions -bool true

# Finder のパスバーを表示する
defaults write com.apple.finder ShowPathbar -bool true

# Finder の検索を現在のフォルダから開始する
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Dock の固定アプリをすべて外す（アプリ自体は削除しない）
defaults write com.apple.dock persistent-apps -array

# Dock に最近使ったアプリを表示しない
defaults write com.apple.dock show-recents -bool false

# スクリーンセーバーを自動開始しない
defaults write com.apple.screensaver idleTime -int 0
defaults -currentHost write com.apple.screensaver idleTime -int 0

# デスクトップのアイコンを非表示にする
defaults write com.apple.finder CreateDesktop -bool false

# ネットワーク上に .DS_Store を作成しない
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Hammerspoon をログイン時に起動する（既存の登録は変更しない）
if [ -d /Applications/Hammerspoon.app ]; then
  osascript <<'APPLESCRIPT'
tell application "System Events"
  if not (exists login item "Hammerspoon") then
    make login item at end with properties {name:"Hammerspoon", path:"/Applications/Hammerspoon.app", hidden:false}
  end if
end tell
APPLESCRIPT
else
  printf 'Hammerspoon が未インストールのため、ログイン項目への登録をスキップしました。\n'
fi

printf '設定を書き込みました。反映のためログアウトまたは再起動してください。\n'
