hfix() {
    history -n &&
        history |
        sort -k2 -k1nr |
        uniq -f1 |
        sort -n |
        cut -c8- > ~/.tmp$$ &&
        history -c &&
        history -r ~/.tmp$$ &&
        history -w &&
        rm ~/.tmp$$
}

#ranger() {[ -n "$RANGER_LEVEL" ] && exit || command ranger "$@"; }

litecli() {
    pager='pspg -s 17 -X --force-uniborder'
    PAGER=$pager command litecli "$@";
}
