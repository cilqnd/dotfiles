# dotfiles

## 概要

Apple Silicon 搭載の Mac で使っている開発環境の設定と、セットアップ・更新用のスクリプトをまとめています。
Ghostty で tmux と Neovim を使い、yabai と skhd でウィンドウの移動や配置をキーボードから操作します。

自作の設定とスクリプトは [MIT ライセンス](LICENSE) で公開しています。

## スクリーンショット

![Ghostty 上で tmux を3分割し、左の Neovim に yabai のスクリプト、右上にファイル一覧、右下に mise の設定を表示した画面](docs/ghostty.png)

## 開発環境

| 用途 | OS・ツール |
| --- | --- |
| OS | macOS（Apple Silicon） |
| ターミナル・シェル | [Ghostty](.config/ghostty/config)、[Zsh](.config/zsh) |
| エディタ | [Neovim](.config/nvim) |
| ペイン・セッション管理 | [tmux](.config/tmux)、[tmuxp](.config/tmuxp) |
| ウィンドウ管理 | [yabai](.config/yabai)、[JankyBorders](.config/borders) |
| キーボード操作 | [skhd](.config/skhd/skhdrc)、[Karabiner-Elements](.config/karabiner) |
| 操作の自動化 | [Hammerspoon](.config/hammerspoon/init.lua) |
| パッケージ・ランタイム管理 | [Homebrew](Brewfile)、[mise](.config/mise/config.toml) |

## セットアップ

macOS を再インストールした後の手順です。Zsh の設定では Homebrew のインストール先を `/opt/homebrew` としています。

### 1. 事前準備

- 再インストール前に、必要なファイル、SSH 鍵、認証情報をバックアップします。
- Mac のユーザー名を変更する場合は、別の管理者アカウントから先に変更します。
- [Brewfile](Brewfile) にある LINE をインストールするため、App Store にサインインします。

次のコマンドで Command Line Tools をインストールし、完了を待ちます。

```sh
xcode-select --install
```

### 2. リポジトリをクローンする

```sh
mkdir -p ~/Dev
git clone https://github.com/cilqnd/dotfiles.git ~/Dev/dotfiles
cd ~/Dev/dotfiles
```

<details>
<summary>SSH を使う場合</summary>

既存の SSH 鍵を復元するか、次のコマンドで新しい鍵を作成します。既存の鍵は上書きしないでください。

```sh
ssh-keygen -t ed25519 -C "your-email@example.com"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
pbcopy < ~/.ssh/id_ed25519.pub
```

公開鍵を GitHub に登録し、接続を確認します。`ssh -T` は認証に成功しても終了コードが 1 になります。

```sh
ssh -T git@github.com
```

HTTPS の代わりに、次のコマンドでクローンします。

```sh
mkdir -p ~/Dev
git clone git@github.com:cilqnd/dotfiles.git ~/Dev/dotfiles
cd ~/Dev/dotfiles
```

</details>

### 3. 設定ファイルをリンクする

**`~/.config` 全体をこのリポジトリにリンクします。** `~/.config`、`~/.zshenv`、`~/.hammerspoon` がすでにある場合は、内容を確認して別名で退避してから実行してください。

```sh
ln -s ~/Dev/dotfiles/.config ~/.config
ln -s ~/Dev/dotfiles/.config/zsh/.zshenv ~/.zshenv
ln -s ~/Dev/dotfiles/.config/hammerspoon ~/.hammerspoon
```

### 4. ツールをインストールする

[bootstrap.sh](scripts/bootstrap.sh) で Homebrew、Brewfile に記載したツール、mise のランタイムをインストールし、yabai、skhd、borders を起動します。

```sh
bash ~/Dev/dotfiles/scripts/bootstrap.sh
```

### 5. macOS の設定を適用する（任意）

[macintosh.sh](scripts/macintosh.sh) は **Dock に固定したアプリをすべて外します**。アプリ自体は削除しません。デスクトップアイコンを非表示にし、キーリピートも変更するので、実行前に内容を確認してください。

```sh
bash ~/Dev/dotfiles/scripts/macintosh.sh
```

### 6. 権限とサービスを確認する

「システム設定」で Hammerspoon、Karabiner-Elements、yabai、skhd に必要な権限（アクセシビリティや入力監視）を許可します。
Hammerspoon、Karabiner-Elements、Google 日本語入力を起動して、初回設定を済ませます。

権限を許可しても yabai や skhd が動かない場合は、該当するサービスを再起動します。

```sh
yabai --restart-service
skhd --restart-service
```

<details>
<summary>ログイン項目とバックグラウンド実行の設定</summary>

「システム設定」→「一般」→「ログイン項目と機能拡張」で、必要なアプリのバックグラウンド実行を許可します。
アプリ名の代わりに開発元の名前が表示されることがあります。

| アプリ | 確認すること |
| --- | --- |
| Hammerspoon | `macintosh.sh` は `/Applications/Hammerspoon.app` がある場合にログイン項目へ登録します。System Events の操作を求められたら許可します。後からインストールした場合は手動で追加します。 |
| yabai・skhd・borders | `bootstrap.sh` で登録したサービスのバックグラウンド実行を許可します。 |
| Karabiner-Elements（Fumihiko Takayama） | Core Service、Console User Server、VirtualHIDDevice のサービスと、ドライバ機能拡張で仮想キーボード・マウス用ドライバを有効にします。 |
| Google 日本語入力（Google LLC） | 入力ソースに追加し、Renderer と Converter を有効にして日本語に変換できるか確認します。 |
| GoogleUpdater（Google LLC） | 更新用の agent と daemon の実行を許可します。 |
| 天気（WeatherMenu） | メニューバーに天気が表示されるか確認します。現在地を使う場合は位置情報の利用を許可します。 |

Karabiner-Elements では、再ログイン後に [karabiner.json](.config/karabiner/karabiner.json) の設定どおり Caps Lock と左 Control が入れ替わっているか確認します。設定画面をログイン項目に追加する必要はありません。

詳しい手順は [Karabiner の必須 macOS 設定](https://karabiner-elements.pqrs.org/docs/manual/misc/required-macos-settings/) と [Apple のログイン項目・機能拡張の説明](https://support.apple.com/en-gb/guide/mac-help/mtusr003/mac) を参照してください。

</details>

<details>
<summary>macOS の設定が反映されないとき</summary>

`macintosh.sh` の実行後にログインし直しても設定が反映されない場合は、「システム設定」で次の項目を確認します。

- 「トラックパッド」で「タップでクリック」を有効にし、「調べる」を 3 本指のタップに設定します。
- 「アクセシビリティ」→「ポインタコントロール」→「トラックパッドオプション」で 3 本指のドラッグを有効にします。
- yabai を使うため、「デスクトップと Dock」→「Mission Control」で「ディスプレイごとに個別の操作スペース」を有効にします。
- 「メニューバー」で天気を有効にし、天気アプリで表示地点を設定します。

</details>

### 7. シェルを読み直して動作を確認する

```sh
exec zsh -l
```

新しいシェルで必要なコマンドがそろっているか確認し、[日常の使い方と更新](#日常の使い方と更新)に進みます。

```sh
cd ~/Dev/dotfiles
bash scripts/update.sh check
```

ターミナルの 24 ビットカラー表示は [24-bit-color.sh](https://gist.github.com/lifepillar/09a44b8cf0f9397465614e622979107f) で確認できます。

## 日常の使い方と更新

### ウィンドウ操作

| キー | 操作 |
| --- | --- |
| `Ctrl + Cmd + H / J / K / L` | 左・下・上・右のウィンドウに移動 |
| `Ctrl + Cmd + P / N` | 前・次のタイル型ウィンドウに移動 |
| `Ctrl + Cmd + Shift + P / N` | 前・次のフローティングウィンドウに移動 |
| `Ctrl + Cmd + F` | ウィンドウの拡大と解除 |

ほかのキー割り当ては [skhdrc](.config/skhd/skhdrc) にまとめています。

### ツールの更新

**一括更新と `update.sh brew` の実行時には、Brewfile にない Homebrew の formula と cask を削除します。**
残したいものは先に [Brewfile](Brewfile) に追記してください。

```sh
cd ~/Dev/dotfiles
bash scripts/update.sh --dry-run  # 実行予定のコマンドを確認
bash scripts/update.sh            # 一括更新
bash scripts/update.sh nvim       # Neovim 関連だけを更新
```

[update.sh](scripts/update.sh) の引数で更新対象を指定できます。

| 引数 | 更新対象 |
| --- | --- |
| `brew` | Homebrew の formula と cask（自動更新機能があるアプリも含む） |
| `mas` | Mac App Store のアプリ（一部を除く） |
| `runtime` | mise のランタイム（初期導入時からバージョンが変わる場合あり） |
| `nvim` | Neovim のプラグイン、Mason、Tree-sitter |
| `tpm` | tmux のプラグイン |

`bash scripts/update.sh brewfile` は、この Mac のインストール状況で Brewfile を上書きします。初期セットアップでは使いません。

### tmuxp から更新する

`tmuxp load dotfiles` で新しいセッションを作ると、`git pull --ff-only`、一括更新、変更内容の表示を順に実行します。
コミットとプッシュは差分を確認してから手動で行います。
