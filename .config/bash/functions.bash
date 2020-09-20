is_interactive_shell() {
  [[ "$-" =~ "i" ]]
}

litecli() {
    pager='pspg -s 17 -X --force-uniborder'
    PAGER=$pager command litecli "$@";
}
