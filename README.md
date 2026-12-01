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
5. yabai・skhd・borders のサービス登録と起動。

### 5. macOS 設定の適用（任意）

`macintosh.sh` は Dock の登録アプリの消去、デスクトップアイコンの非表示、キーリピートなどを変更する。
実行前に [スクリプト](scripts/macintosh.sh) を確認する。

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
Homebrew の cask 更新には `--greedy-auto-updates` を指定し、アプリ自身に更新機能があるものも更新対象に含める。
ランタイムは `mise upgrade` により更新されるため、bootstrap で導入したバージョンから変わる場合がある。
**Homebrew の更新では、Brewfile にない formula / cask を削除する**。追加で導入したものは、先に Brewfile へ反映する。
`update.sh brewfile` は現在の Mac のインストール状況で Brewfile を上書きする操作なので、初期復元には使わない。

### 7. 権限設定とサービスの確認

- システム設定で Hammerspoon、Karabiner-Elements、yabai、skhd などに必要な権限（アクセシビリティ・入力監視など）を許可する。
- Hammerspoon、Karabiner-Elements、Google 日本語入力などを起動して初回設定する。
- Hammerspoon は `macintosh.sh` でログイン項目に登録する（`/Applications/Hammerspoon.app` が存在する場合のみ）。実行時に System Events の操作許可を求められた場合は許可し、システム設定 → 一般 → ログイン項目と機能拡張で登録を確認する。未インストールでスキップされた場合は、インストール後にこの登録処理を実行するか、画面から追加する。
- yabai・skhd・borders は `bootstrap.sh` でサービス登録・起動する。必要なバックグラウンド実行の許可を確認する。

権限を許可した後、yabai・skhd が動作しない場合は `yabai --restart-service`、`skhd --restart-service` で再起動する。

macOS 設定の反映を確認し、必要に応じてログアウトまたは再起動する。

### 8. アプリが管理するバックグラウンド項目（手動）

アプリを初回起動してセットアップした後、システム設定 → 一般 → ログイン項目と機能拡張 →「アプリのバックグラウンドアクティビティ」（OS によっては「バックグラウンドでの実行を許可」）を開く。
必要なアプリの項目を許可する。表示名はアプリ名ではなく開発元名になる場合がある。
これらの許可はスクリプトでは変更しない。

以下は 2026-11-10 の `sfltool dumpbtm` で、関連サービスが有効・許可済みであることを確認した項目を参考にしている。再インストール後の表示名・構成はバージョンによって異なる。

| 対象 | 手動で行うこと・確認すること |
|---|---|
| Karabiner-Elements（開発元：Fumihiko Takayama） | アプリを起動して初回セットアップを完了する。バックグラウンド項目を許可し、Core Service・Console User Server・VirtualHIDDevice 関連のサービスを有効に保つ。 |
| Google 日本語入力（Google LLC） | インストーラーの案内に従ってセットアップし、必要に応じてログアウト・再ログインする。キーボードの入力ソースに追加し、日本語変換ができることを確認する。現在は Renderer・Converter が有効。 |
| GoogleUpdater（Google LLC） | Google アプリの初回セットアップ後、更新用バックグラウンド項目を許可する。現在は更新用の agent・daemon が有効。 |
| 天気（WeatherMenu） | メニューバーの天気表示を確認する。表示地点を設定し、現在地を使う場合は位置情報の利用を許可する。現在は WeatherMenu が有効。 |

Karabiner-Elements は、さらに次の手順で確認する。

1. システム設定 → プライバシーとセキュリティ → アクセシビリティで、初回セットアップが案内する項目を許可する。入力監視を求められるバージョンでは、それも許可する。
2. システム設定 → 一般 → ログイン項目と機能拡張 → ドライバ機能拡張で、Karabiner の仮想キーボード・マウス用ドライバを許可する。
3. このリポジトリの `.config/karabiner/karabiner.json` が読み込まれていることを確認する。Caps Lock と左 Control の入れ替えはこのファイルに設定済み。
4. 再ログイン後も Caps Lock と左 Control の入れ替えが機能することを確認する。Karabiner の設定画面自体を「ログイン時に開く」へ追加する必要はない。

詳しくは [Karabiner の必須 macOS 設定](https://karabiner-elements.pqrs.org/docs/manual/misc/required-macos-settings/) と [Apple のログイン項目・機能拡張の説明](https://support.apple.com/en-gb/guide/mac-help/mtusr003/mac) を参照。
Hammerspoon のログイン項目登録と yabai・skhd・borders のサービス登録は、前述のスクリプトで行う。

## macOS 設定の反映確認

以下は `macintosh.sh` で設定する。実行後にログアウトして再ログインし、反映を確認する。
macOS のバージョンや接続デバイスによって反映されない場合は、システム設定で手動設定する。

- トラックパッド：タップでクリック。
- アクセシビリティ → ポインタコントロール → トラックパッドオプション：3 本指でドラッグ。
- トラックパッド：「調べる」を 3 本指のタップに設定。
- デスクトップと Dock → Mission Control：「ディスプレイごとに個別の操作スペース」を有効にする（yabai 用）。
- メニューバー：天気を表示する。スクリプトで反映されない場合は、システム設定 → メニューバー → 天気で有効にする。天気アプリで表示地点を確認し、現在地を使う場合は位置情報の利用を許可する。

アプリへのアクセシビリティ・入力監視などの権限許可、Apple Account へのサインイン、各アプリの初回設定は手動で行う。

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
