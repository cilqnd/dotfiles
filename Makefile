DOTPATH    := $(realpath $(dir $(lastword $(MAKEFILE_LIST))))
CANDIDATES := $(wildcard .??*)
EXCLUSIONS := .DS_Store .git .gitmodules
DOTFILES   := $(filter-out $(EXCLUSIONS), $(CANDIDATES))

list:
	@echo $(DOTPATH)
	@$(foreach val, $(DOTFILES), /bin/ls -dF $(val);)

install:
	@$(foreach val, $(DOTFILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)

uninstall:
	@-$(foreach val, $(DOTFILES), rm -vrf $(HOME)/$(val);)
