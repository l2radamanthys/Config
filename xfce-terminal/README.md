# XFCE4 Terminal

Configuración y esquemas de colores para `xfce4-terminal`.

## Archivos incluidos

- `xfce4-terminal.xml`: configuración actual basada en **xfconf** (Ubuntu 24.04 / XFCE 4.18+). Define fuente `Meslo LG S for Powerline 12`, paleta oscura personalizada, transparencia al `90%`, cursor I-Beam parpadeante y scroll ilimitado.
- `terminal/terminalrc` y `terminal/accels.scm`: archivos legacy usados por versiones anteriores de `xfce4-terminal`.
- `terminal/colorschemes/`: colección de temas de colores Base16.

## Instalación

```bash
sudo apt update
sudo apt install xfce4-terminal
```

## Restaurar configuración

### 1. Instalar esquemas de colores

```bash
mkdir -p ~/.local/share/xfce4/terminal
cp -r ./terminal/colorschemes ~/.local/share/xfce4/terminal/
```

### 2. Restaurar preferencias (XFCE 4.18+ / Ubuntu 24.04)

```bash
mkdir -p ~/.config/xfce4/xfconf/xfce-perchannel-xml
cp xfce4-terminal.xml ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-terminal.xml
```

> **Nota:** Si `xfconfd` está corriendo, reinicia sesión o recarga el servicio para que tome los cambios del archivo XML.

### Respaldar cambios actuales

```bash
cp ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-terminal.xml ./xfce4-terminal.xml
```
