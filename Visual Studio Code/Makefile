.PHONY: comandos install backup install-extensions

USER_DIR := $(HOME)/.config/Code/User

comandos:
	@echo "COMANDOS DISPONIBLES"
	@echo ""
	@echo "  make install             - Copiar settings.json y keybindings.json a VS Code"
	@echo "  make backup              - Respaldar configuración y extensiones instaladas al repo"
	@echo "  make install-extensions  - Instalar todas las extensiones listadas en extensions.txt"
	@echo ""

install:
	@mkdir -p "$(USER_DIR)"
	@cp settings.json "$(USER_DIR)/settings.json"
	@cp keybindings.json "$(USER_DIR)/keybindings.json"

backup:
	@cp -f "$(USER_DIR)/settings.json" settings.json
	@cp -f "$(USER_DIR)/keybindings.json" keybindings.json
	@code --list-extensions | sort > extensions.txt

install-extensions:
	@xargs -n 1 code --install-extension < extensions.txt
