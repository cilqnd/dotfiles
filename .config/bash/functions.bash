is_interactive_shell() {
  [[ "$-" =~ "i" ]]
}

is_login_shell() {
  shopt -q login_shell
}

litecli() {
    pager='pspg -s 17 -X --force-uniborder'
    PAGER=$pager command litecli "$@";
}
