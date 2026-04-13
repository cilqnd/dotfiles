# Taps
# echo '# Taps' > Brewfile
# brew tap | xargs -I{} echo 'tap "{}"' >> Brewfile

# Formulae（手動インストールのみ）
echo '' >> Brewfile
echo '# Formulae' >> Brewfile
brew leaves | xargs -I{} echo 'brew "{}"' >> Brewfile

# Casks
echo '' >> Brewfile
echo '# Casks' >> Brewfile
brew list --cask | xargs -I{} echo 'cask "{}"' >> Brewfile

# Mac App Store
# 除外したいApple純正アプリ
EXCLUDE="Pages|Numbers|Keynote|GarageBand|iMovie|Freeform|TestFlight|Xcode|Final Cut Pro|Logic Pro|Motion|Compressor|MainStage|Facetime|Messages|Safari"

echo '' >> Brewfile
echo '# Mac App Store' >> Brewfile
mas list \
  | grep -vE "$EXCLUDE" \
  | awk '{id=$1; $1=""; name=$0; gsub(/^ /, "", name); gsub(/ \([0-9.]+\)$/, "", name); print "mas \""name"\", id: "id}' \
  >> Brewfile
