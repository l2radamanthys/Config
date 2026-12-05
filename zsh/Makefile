.PHONY: comandos install backup diff_config diff_alias diff_bashrc

comandos:
	@echo "COMANDOS DISPONIBLES"
	@echo ""
	@echo "  make install      - Copiar configuraciones al directorio HOME"
	@echo "  make backup       - Respaldar configuraciones actuales desde HOME al repo"
	@echo "  make diff_config  - Comparar .zshrc con ~/.zshrc usando diffuse"
	@echo "  make diff_alias   - Comparar .my_aliases con ~/.my_aliases"
	@echo "  make diff_bashrc  - Comparar .bashrc con ~/.bashrc"
	@echo ""

install:
	@cp .zshrc ~/.zshrc
	@cp .my_aliases ~/.my_aliases
	@cp .bashrc ~/.bashrc
	@cp .profile ~/.profile
	@mkdir -p ~/.oh-my-zsh/custom/themes
	@cp themes/blokkzh.zsh-theme ~/.oh-my-zsh/custom/themes/blokkzh.zsh-theme

backup:
	@cp -f ~/.zshrc .zshrc
	@cp -f ~/.my_aliases .my_aliases
	@cp -f ~/.bashrc .bashrc
	@cp -f ~/.profile .profile
	@mkdir -p themes
	@if [ -f ~/.oh-my-zsh/custom/themes/blokkzh.zsh-theme ]; then cp -f ~/.oh-my-zsh/custom/themes/blokkzh.zsh-theme themes/blokkzh.zsh-theme; fi

diff_config:
	@diffuse .zshrc ~/.zshrc

diff_alias:
	@diffuse .my_aliases ~/.my_aliases

diff_bashrc:
	@diffuse .bashrc ~/.bashrc
