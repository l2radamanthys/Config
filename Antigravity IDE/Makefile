.PHONY: comandos install backup

USER_DIR := $(HOME)/.config/Antigravity IDE/User

comandos:
	@echo "COMANDOS DISPONIBLES"
	@echo ""
	@echo "  make install  - Copiar settings.json y keybindings.json a Antigravity IDE"
	@echo "  make backup   - Respaldar settings.json y keybindings.json actuales al repo"
	@echo ""

install:
	@mkdir -p "$(USER_DIR)"
	@cp settings.json "$(USER_DIR)/settings.json"
	@cp keybindings.json "$(USER_DIR)/keybindings.json"

backup:
	@cp -f "$(USER_DIR)/settings.json" settings.json
	@cp -f "$(USER_DIR)/keybindings.json" keybindings.json
