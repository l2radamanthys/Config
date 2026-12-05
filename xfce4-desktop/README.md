# XFCE4 Desktop

Configuración completa del entorno de escritorio **XFCE4** en Ubuntu 24.04 LTS, incluyendo apariencia, gestor de ventanas, atajos de teclado, panel, notificaciones, energía y acciones personalizadas de Thunar.

## Configuración actual del equipo

- **Tema GTK**: `Yaru-blue`
- **Tema de íconos**: `Vimix-Beryl`
- **Fuente de interfaz**: `SF Pro Text 10`
- **Fuente monoespaciada**: `MesloLGSDZ Nerd Font Propo 10`
- **Navegador por defecto**: `brave-browser`
- **Disposición de botones de ventana**: `:minimize,maximize,close`

## Archivos incluidos

| Ruta | Destino en el sistema | Descripción |
| :--- | :--- | :--- |
| `xfconf/xsettings.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Tema GTK, íconos, fuentes y renderizado Xft. |
| `xfconf/xfwm4.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Gestor de ventanas (`xfwm4`), compositor y comportamiento. |
| `xfconf/xfce4-keyboard-shortcuts.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Atajos de teclado personalizados de comandos y ventanas. |
| `xfconf/xfce4-panel.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Configuración de paneles y complementos. |
| `xfconf/xfce4-power-manager.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Gestión de energía y batería. |
| `xfconf/xfce4-notifyd.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Estilo y posición de notificaciones. |
| `xfconf/keyboards.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Configuración del teclado. |
| `xfconf/thunar.xml` | `~/.config/xfce4/xfconf/xfce-perchannel-xml/` | Preferencias del gestor de archivos Thunar. |
| `helpers.rc` | `~/.config/xfce4/helpers.rc` | Aplicaciones preferidas (navegador, terminal). |
| `Thunar/uca.xml` | `~/.config/Thunar/uca.xml` | Acciones personalizadas del menú contextual de Thunar. |
| `.gtkrc-2.0` / `.gtkrc-xfce` | `~/` | Personalización GTK2 legacy. |
| `MacOS theme/` y `notebook/` | — | Capturas de referencia y ajustes previos. |

## Instalación base de XFCE4

```bash
sudo apt update
sudo apt install xfce4 xfce4-goodies xfce4-whiskermenu-plugin
```

> Si se desea el PPA actualizado del menú Whisker:
> ```bash
> sudo add-apt-repository ppa:gottcode/gcppa
> sudo apt update
> sudo apt install xfce4-whiskermenu-plugin
> ```

## Temas, íconos y fuentes

### Íconos Vimix-Beryl

- Snap: `sudo snap install icon-theme-vimix` o descarga manual desde <https://www.pling.com/p/1273372/> (instalar en `~/.local/share/icons/` o `~/.icons/`).

### Fuentes San Francisco Pro (SF Pro)

Descargar desde <https://github.com/sahibjotsaggu/San-Francisco-Pro-Fonts> y copiar los `.ttf`/`.otf` en `~/.local/share/fonts/`:

```bash
mkdir -p ~/.local/share/fonts/sf-pro
cp /ruta/descarga/San-Francisco-Pro-Fonts/*.otf ~/.local/share/fonts/sf-pro/
fc-cache -fv
```

### Temas adicionales de referencia

- **macOS Theme**: <https://www.pling.com/p/1210386/>
- **Adwaita**: <https://www.gnome-look.org/p/1293054/>
- **Plano Dark (bordes de ventana)**: <https://www.xfce-look.org/p/1174518/>
- **ocs-url** (instalador de temas desde Pling/xfce-look): <https://www.opendesktop.org/p/1136805/>

## Restaurar o respaldar configuración

### Restaurar

> **Recomendación:** Hazlo con XFCE detenido o reinicia sesión justo después para que `xfconfd` no sobrescriba los archivos XML.

```bash
mkdir -p ~/.config/xfce4/xfconf/xfce-perchannel-xml ~/.config/Thunar
cp xfconf/*.xml ~/.config/xfce4/xfconf/xfce-perchannel-xml/
cp helpers.rc ~/.config/xfce4/helpers.rc
cp Thunar/uca.xml ~/.config/Thunar/uca.xml
```

Para recargar el panel y el gestor de ventanas:

```bash
xfce4-panel -r && xfwm4 --replace &
```

### Respaldar cambios actuales del equipo

```bash
for f in xsettings.xml xfwm4.xml xfce4-keyboard-shortcuts.xml xfce4-panel.xml xfce4-power-manager.xml xfce4-notifyd.xml keyboards.xml thunar.xml; do
  cp ~/.config/xfce4/xfconf/xfce-perchannel-xml/$f xfconf/$f
done
cp ~/.config/xfce4/helpers.rc helpers.rc
cp ~/.config/Thunar/uca.xml Thunar/uca.xml
```
