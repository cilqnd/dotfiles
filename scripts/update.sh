#!/usr/bin/env sh

# update simple-bar
echo '=== SIMPLE-BAR start ==='
cd "$HOME/Library/Application Support/Übersicht/widgets/simple-bar/"
git pull
cd -
echo '=== SIMPLE-BAR done ==='

echo '\n'

# update skk-dict
echo '=== SKK-DICT start ==='
cd ~/Dev/dict
git pull
cd -
echo '=== SKK-DICT done ==='

echo '\n'

# update nvim plugins, LSPs and parsers
echo '=== NVIM start ==='
nvim --headless +"Lazy! update" +MasonUpdateAll +TSUpdateSync +quitall
echo '\n'
echo '=== NVIM done ==='

echo '\n'

# udpate tmux plugins
echo '=== TMUX start ==='
$XDG_DATA_HOME/tmux/plugins/tpm/scripts/update_plugin.sh all
echo '=== TMUX done ==='

echo '\n'

# update brew packages
echo '=== BREW start ==='
brew update
echo '=== BREW done ==='
echo '\n'
echo '=== BREW cask start ==='
brew upgrade --greedy
echo '=== BREW caskdone ==='
