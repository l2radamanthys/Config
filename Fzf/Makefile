.PHONY: comandos install backup diff_zsh diff_bash

comandos:
	@echo "COMANDOS DISPONIBLES"
	@echo ""
	@echo "  make install    - Copiar .fzf.zsh y .fzf.bash a HOME"
	@echo "  make backup     - Respaldar ~/.fzf.zsh y ~/.fzf.bash al repo"
	@echo "  make diff_zsh   - Comparar .fzf.zsh con ~/.fzf.zsh"
	@echo "  make diff_bash  - Comparar .fzf.bash con ~/.fzf.bash"
	@echo ""

install:
	@cp .fzf.zsh ~/.fzf.zsh
	@cp .fzf.bash ~/.fzf.bash

backup:
	@cp -f ~/.fzf.zsh .fzf.zsh
	@cp -f ~/.fzf.bash .fzf.bash

diff_zsh:
	@diffuse .fzf.zsh ~/.fzf.zsh

diff_bash:
	@diffuse .fzf.bash ~/.fzf.bash
