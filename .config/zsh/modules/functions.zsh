nvim() {
	while command nvim "$@"; [ $? -eq 1 ]; do; done
}
