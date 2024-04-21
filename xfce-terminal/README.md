# Configuración terminal XFCE

## Instalación

Instalar terminal

	sudo apt-get update
	sudo apt-get install xfce4-terminal

Instalar themes

    git clone git@github.com:tinted-theming/base16-xfce4-terminal.git
    mkdir -p ~/.local/share/xfce4/terminal
    cp -r base16-xfce-terminal/colorschemes ~/.local/share/xfce4/terminal

Copiar configuración

	cp -r ./terminal ~/.config/xfce4/