litecli() {
    pager='pspg -s 17 -X --force-uniborder'
    PAGER=$pager command litecli "$@";
}
