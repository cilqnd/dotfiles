# dotfiles

- ユーザー名は、別の管理者アカウントを用意し、それにログインしてから、変更したいアカウントのユーザー名を変更できる
- トラックパッドでタップでクリックに
- トラックパッドで 3 本指でドラッグできるように。アクセシビリティから
- 調べるを 3 本指でできるように

## dotfiles を clone

mkdir Dev
cd Dev

### ssh 設定

ssh-keygen -t ed25519 -C "<your-email@example.com>"

### パスフレーズは空で

ssh-add --apple-use-keychain ~/.ssh/id_ed25519

### github の ssh 設定して疎通確認

ssh -T git@github.com

### clone

git clone <git@github.com>:cilqnd/dotfiles.git

## シンボリックリンク作成

```
ln -fnsv ~/Dev/dotfiles/.config ~/.config
ln -fnsv ~/Dev/dotfiles/.config/zsh/.zshenv ~/.zshenv
ln -fnsv ~/Dev/dotfiles/.config/hammerspoon ~/.hammerspoon
```

## true color 対応できてるか確認

`curl -s https://gist.githubusercontent.com/lifepillar/09a44b8cf0f9397465614e622979107f/raw/24-bit-color.sh | bash`
