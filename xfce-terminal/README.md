# Configuración terminal XFCE

## Instalación

Instalar terminal

	sudo apt-get update
	sudo apt-get install xfce4-terminal

Instalar themes

    cp -r ./terminal/colorschemes ~/.local/share/xfce4/terminal

Copiar configuración

	cp -r ./terminal ~/.config/xfce4/terminalrc
    cp -r ./terminal ~/.config/xfce4/accels.scm