# dotfiles

macOS 用の設定ファイルと環境構築スクリプトです。

## 開発環境

| 用途 | ツール |
| --- | --- |
| ターミナル・シェル | [Ghostty](.config/ghostty/config)、[Zsh](.config/zsh) |
| エディタ | [Neovim](.config/nvim) |
| ペイン・セッション管理 | [tmux](.config/tmux)、[tmuxp](.config/tmuxp) |
| ウィンドウ管理 | [yabai](.config/yabai)、[JankyBorders](.config/borders) |
| キーボード操作 | [skhd](.config/skhd/skhdrc)、[Karabiner-Elements](.config/karabiner) |
| 操作の自動化 | [Hammerspoon](.config/hammerspoon/init.lua) |
| パッケージ・ランタイム管理 | [Homebrew](Brewfile)、[mise](.config/mise/config.toml) |

## セットアップ

Zsh の設定では Homebrew のインストール先を `/opt/homebrew` としています。
macOS を再インストールする場合は、事前に必要なファイル、SSH 鍵、認証情報をバックアップしてください。

### 1. Command Line Tools のインストール

```sh
xcode-select --install
```

### 2. リポジトリのクローン

[SSH でクローンする場合の手順](docs/macos.md#ssh-でのクローン)

```sh
mkdir -p ~/Dev
git clone https://github.com/cilqnd/dotfiles.git ~/Dev/dotfiles
cd ~/Dev/dotfiles
```

### 3. シンボリックリンクの作成

`~/.config` 全体をリポジトリ内の `.config` にリンクします。
`~/.config`、`~/.zshenv`、`~/.hammerspoon` がすでにある場合は、内容を確認して別名で退避してください。

```sh
ln -s ~/Dev/dotfiles/.config ~/.config
ln -s ~/Dev/dotfiles/.config/zsh/.zshenv ~/.zshenv
ln -s ~/Dev/dotfiles/.config/hammerspoon ~/.hammerspoon
```

### 4. 開発ツールのインストール

[Brewfile](Brewfile) に含まれる LINE をインストールするため、先に App Store にサインインします。

```sh
./scripts/bootstrap.sh
```

[bootstrap.sh](scripts/bootstrap.sh) は Homebrew と Brewfile に記載したツールをインストールします。
続いて mise でランタイムをインストールし、yabai、skhd、borders を起動します。

### 5. macOS の設定（任意）

[macintosh.sh](scripts/macintosh.sh) は Dock に固定したアプリをすべて外し、デスクトップのアイコンを非表示にします。
キーリピートの設定も変わるため、実行前にスクリプトの内容を確認してください。

```sh
./scripts/macintosh.sh
```

### 6. アプリの権限設定

「システム設定」で、アプリごとに必要な権限（アクセシビリティや入力監視）を付与します。

| 作業 | 対象 |
| --- | --- |
| 権限の確認 | Hammerspoon、Karabiner-Elements、yabai、skhd |
| 初回起動と設定 | Hammerspoon、Karabiner-Elements、Google 日本語入力 |

[ログイン項目とバックグラウンド実行の設定](docs/macos.md#ログイン項目とバックグラウンド実行)

### 7. 動作確認

```sh
exec zsh -l
```

新しいシェルで、ツールの更新に必要なコマンドがそろっているか確認します。

```sh
cd ~/Dev/dotfiles
./scripts/update.sh check
```

[設定が反映されない場合の確認手順](docs/macos.md#トラブルシューティング)

## 使い方

### ウィンドウ操作

| キー | 操作 |
| --- | --- |
| `Ctrl + Cmd + H / J / K / L` | 左・下・上・右のウィンドウに移動 |
| `Ctrl + Cmd + P / N` | 前・次のタイル型ウィンドウに移動 |
| `Ctrl + Cmd + Shift + P / N` | 前・次のフローティングウィンドウに移動 |
| `Ctrl + Cmd + F` | ウィンドウの最大化と解除 |

ほかのキー割り当ては [skhdrc](.config/skhd/skhdrc) にまとめています。

### ツールの更新

一括更新や `./scripts/update.sh brew` を実行すると、**Brewfile にない Homebrew の formula と cask が削除されます**。
残したいパッケージは更新前に [Brewfile](Brewfile) に追記してください。

| コマンド | 更新対象 |
| --- | --- |
| `./scripts/update.sh` | 一括更新 |
| `./scripts/update.sh brew` | Homebrew の formula と cask |
| `./scripts/update.sh mas` | Mac App Store アプリ（一部を除く） |
| `./scripts/update.sh runtime` | mise のランタイム（未使用バージョンを削除） |
| `./scripts/update.sh nvim` | Neovim のプラグイン、Mason、Tree-sitter |
| `./scripts/update.sh tpm` | tmux プラグイン |

`--dry-run` を付けると、実行予定のコマンドを確認できます。

`./scripts/update.sh brewfile` は、インストール済みのパッケージをもとに Brewfile を再生成します。初期セットアップでは使いません。

### tmuxp からの一括更新

`tmuxp load dotfiles` で新しいセッションを作ると、まず `git pull --ff-only` を実行します。
成功するとツールを一括更新し、更新後の差分を表示します。
