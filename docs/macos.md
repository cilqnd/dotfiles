# macOS のセットアップ補足

[README に戻る](../README.md#セットアップ)

## SSH でのクローン

登録済みの SSH 鍵を使う場合は、必要に応じてバックアップから復元し、接続確認に進みます。

### 新しい SSH 鍵の作成

既存の鍵を上書きしないように注意してください。

```sh
ssh-keygen -t ed25519 -C "your-email@example.com"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
pbcopy < ~/.ssh/id_ed25519.pub
```

コピーした公開鍵を GitHub に登録します。

### 接続確認

`ssh -T` は認証に成功しても終了コードが 1 になります。

```sh
ssh -T git@github.com
```

### クローン

```sh
mkdir -p ~/Dev
git clone git@github.com:cilqnd/dotfiles.git ~/Dev/dotfiles
cd ~/Dev/dotfiles
```

[シンボリックリンクの作成に進む](../README.md#3-シンボリックリンクの作成)

## ログイン項目とバックグラウンド実行

「システム設定」→「一般」→「ログイン項目と機能拡張」で、必要なアプリのバックグラウンド実行を許可します。
アプリ名の代わりに開発元の名前が表示されることがあります。

| アプリ | 確認すること |
| --- | --- |
| Hammerspoon | [macintosh.sh](../scripts/macintosh.sh) の実行時に `/Applications/Hammerspoon.app` があれば、ログイン項目に登録されます。System Events の操作を求められたら許可します。後からインストールした場合は手動でログイン項目に追加します。 |
| yabai・skhd・borders | [bootstrap.sh](../scripts/bootstrap.sh) で登録したサービスのバックグラウンド実行を許可します。 |
| Karabiner-Elements（Fumihiko Takayama） | Core Service、Console User Server、VirtualHIDDevice を有効にします。「ドライバ機能拡張」で仮想キーボード・マウス用のドライバも有効にします。 |
| Google 日本語入力（Google LLC） | 入力ソースに追加し、Renderer と Converter を有効にして日本語に変換できるか確認します。 |
| GoogleUpdater（Google LLC） | 更新用の agent と daemon の実行を許可します。 |
| 天気（WeatherMenu） | メニューバーに天気が表示されるか確認します。現在地を使う場合は位置情報の利用を許可します。 |

[karabiner.json](../.config/karabiner/karabiner.json) では Caps Lock と左 Control を入れ替えています。
再ログイン後に両キーの動作を確認します。Karabiner-Elements の設定画面をログイン項目に追加する必要はありません。

詳しくは [Karabiner の必須 macOS 設定](https://karabiner-elements.pqrs.org/docs/manual/misc/required-macos-settings/) と [Apple のログイン項目・機能拡張の説明](https://support.apple.com/en-gb/guide/mac-help/mtusr003/mac) を参照してください。

## トラブルシューティング

### yabai や skhd が動かない場合

権限を設定した後も動かないサービスを再起動します。

```sh
yabai --restart-service
skhd --restart-service
```

### macOS の設定が反映されない場合

`macintosh.sh` の実行後にログインし直しても設定が反映されない場合は、「システム設定」で次の項目を確認します。

- 「トラックパッド」で「タップでクリック」を有効にし、「調べる」を 3 本指のタップに設定します。
- 「アクセシビリティ」→「ポインタコントロール」→「トラックパッドオプション」で 3 本指のドラッグを有効にします。
- yabai を使うため、「デスクトップと Dock」→「Mission Control」で「ディスプレイごとに個別の操作スペース」を有効にします。
- 「メニューバー」で天気を有効にし、天気アプリで表示地点を設定します。

### ターミナルの色表示

[24-bit-color.sh](https://gist.github.com/lifepillar/09a44b8cf0f9397465614e622979107f) で 24 ビットカラーの表示を確認できます。
