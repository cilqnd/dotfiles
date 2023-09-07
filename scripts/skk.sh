#!/usr/bin/env sh

# 辞書
git clone https://github.com/skk-dev/dict.git ~/Dev/dict
skkdic-expr2 SKK-JISYO.JIS2 + SKK-JISYO.JIS2004 + SKK-JISYO.JIS3_4 + SKK-JISYO.L + SKK-JISYO.L.unannotated + SKK-JISYO.M + SKK-JISYO.ML + SKK-JISYO.S + SKK-JISYO.assoc + SKK-JISYO.china_taiwan + SKK-JISYO.china_taiwan.header + SKK-JISYO.edict + SKK-JISYO.edict2 + SKK-JISYO.emoji + SKK-JISYO.fullname + SKK-JISYO.geo + SKK-JISYO.hukugougo + SKK-JISYO.itaiji + SKK-JISYO.itaiji.JIS3_4 + SKK-JISYO.ivd + SKK-JISYO.jinmei + SKK-JISYO.law + SKK-JISYO.lisp + SKK-JISYO.mazegaki + SKK-JISYO.noregist + SKK-JISYO.not_wrong + SKK-JISYO.notes + SKK-JISYO.okinawa + SKK-JISYO.pinyin + SKK-JISYO.propernoun + SKK-JISYO.pubdic+ + SKK-JISYO.requested + SKK-JISYO.station + SKK-JISYO.wrong + SKK-JISYO.wrong.annotated | skkdic-sort > SKK-JISYO.FULL

# aquaskk
ln -sfnv $XDG_CONFIG_HOME/aquaskk/keymap.conf $HOME/Library/Application\ Support/AquaSKK/keymap.conf
