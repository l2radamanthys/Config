.PHONY: comandos install-predator install-notebook install-pc backup

comandos:
	@echo "COMANDOS DISPONIBLES"
	@echo ""
	@echo "  make install-predator  - Instalar perfil actual (i9 Compact + NVIDIA RTX 4060)"
	@echo "  make install-notebook  - Instalar perfil notebook anterior"
	@echo "  make install-pc        - Instalar perfil PC de escritorio"
	@echo "  make backup            - Respaldar ~/.conkyrc actual hacia conkyrc_predator"
	@echo ""

install-predator:
	@cp conkyrc_predator ~/.conkyrc

install-notebook:
	@cp conkyrc_notebook ~/.conkyrc

install-pc:
	@cp conkyrc_pc ~/.conkyrc

backup:
	@cp -f ~/.conkyrc conkyrc_predator
