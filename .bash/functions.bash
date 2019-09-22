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

tmux_pane_border() {
    cd $1 && __git_ps1 "G:%s "
}
