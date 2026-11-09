# dotfiles

## macOS 再インストール後の環境構築

基本の順序は **clone → 設定ファイルのリンク → bootstrap.sh → macintosh.sh（任意）→ update.sh**。
各スクリプトは独立しているため、それぞれ個別に実行する。
現在の zsh 設定は Apple Silicon の Homebrew パス（`/opt/homebrew`）を前提としている。

### 1. 事前準備

- 必要なファイル・SSH鍵・認証情報は再インストール前にバックアップする。このリポジトリだけでは復元できない。
- 必要ならユーザー名を先に変更する。別の管理者アカウントにログインして作業する。
- App Store に Apple Account でサインインする（Brewfile の LINE のインストールに使用）。
- Command Line Tools をインストールし、画面上のインストール完了を待つ。

```sh
xcode-select --install
```

### 2. SSH 設定と clone

既存のSSH鍵を復元するか、新しい鍵を作成する。新しく作成する場合は既存の鍵を上書きしないこと。

```sh
ssh-keygen -t ed25519 -C "your-email@example.com"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
pbcopy < ~/.ssh/id_ed25519.pub
```

公開鍵を GitHub の SSH keys に登録してから接続を確認する。
`ssh -T` は認証成功のメッセージが表示されればよい（終了コードは 1 になる）。

```sh
ssh -T git@github.com
mkdir -p ~/Dev
cd ~/Dev
git clone git@github.com:cilqnd/dotfiles.git
cd dotfiles
```

### 3. 設定ファイルのシンボリックリンク

既存の `~/.config`、`~/.zshenv`、`~/.hammerspoon` がある場合は、先に内容を確認して別名でバックアップする。
特に `~/.config` が実ディレクトリの場合は、そのまま次のコマンドを実行しない。

```sh
ln -s ~/Dev/dotfiles/.config ~/.config
ln -s ~/Dev/dotfiles/.config/zsh/.zshenv ~/.zshenv
ln -s ~/Dev/dotfiles/.config/hammerspoon ~/.hammerspoon
```

### 4. 初期セットアップ

```sh
bash ~/Dev/dotfiles/scripts/bootstrap.sh
```

以下を順番に実行する。

1. Command Line Tools の存在確認（未導入ならインストーラーを起動して終了するので、完了後に再実行）。
2. Homebrew のインストールと、このプロセスでの PATH 設定。
3. Brewfile の CLI・GUI・App Store アプリのインストール。
4. `.config/mise/config.toml` に指定したランタイムのインストール。

### 5. macOS 設定の適用（任意）

`macintosh.sh` は Dock の登録アプリの消去、デスクトップアイコンの非表示、キーリピートなどを変更する。
実行前に [スクリプト](scripts/macintosh.sh) を確認する。壁紙の指定ファイルなど、OS によって存在しないものは手動で設定する。

```sh
bash ~/Dev/dotfiles/scripts/macintosh.sh
```

### 6. シェルの再読み込みと更新

bootstrap が正常終了したら、ログインシェルを起動して設定を読み込む。

```sh
exec zsh -l
```

続いて必要なコマンドを確認し、更新する。

```sh
cd ~/Dev/dotfiles
bash scripts/update.sh check
bash scripts/update.sh
```

`update.sh` は Homebrew、App Store アプリ、mise ランタイム、Neovim、tmux プラグインを更新する。
ランタイムは `mise upgrade` により更新されるため、bootstrap で導入したバージョンから変わる場合がある。
**Homebrew の更新では、Brewfile にない formula / cask を削除する**。追加で導入したものは、先に Brewfile へ反映する。
`update.sh brewfile` は現在の Mac のインストール状況で Brewfile を上書きする操作なので、初期復元には使わない。

### 7. 権限設定とサービス起動

- システム設定で Hammerspoon、Karabiner-Elements、yabai、skhd などに必要な権限（アクセシビリティ・入力監視など）を許可する。
- Hammerspoon、Karabiner-Elements、Google 日本語入力などを起動して初回設定する。
- yabai、skhd、borders のサービスを起動する（bootstrap / update は初回起動を行わない）。

```sh
yabai --start-service
skhd --start-service
brew services start borders
```

macOS 設定の反映を確認し、必要に応じてログアウトまたは再起動する。

## 手動で設定する項目

- トラックパッド：タップでクリック。
- アクセシビリティ：3 本指でドラッグ。
- トラックパッド：「調べる」を 3 本指のタップに設定。

## 日常の更新

```sh
cd ~/Dev/dotfiles
bash scripts/update.sh
```

対象を絞る場合は `brew` / `mas` / `runtime` / `nvim` / `tpm` を指定する。
詳細は `bash scripts/update.sh --help` を参照。

## true color 対応の確認

```sh
curl -s https://gist.githubusercontent.com/lifepillar/09a44b8cf0f9397465614e622979107f/raw/24-bit-color.sh | bash
```
