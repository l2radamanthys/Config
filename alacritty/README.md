# Alacritty

Configuración del emulador de terminal acelerado por GPU [Alacritty](https://alacritty.org/) (formato TOML).

## Configuración actual (`alacritty.toml`)

- **Opacidad de ventana**: `0.9`
- **Fuente**: `MesloLGL Nerd Font` tamaño `12.0`
- **Cursor**: `Beam` en modo normal y `Block` en modo Vi
- **Portapapeles**: copia automática al seleccionar (`selection.save_to_clipboard = true`)

## Instalación en Ubuntu

```bash
sudo add-apt-repository ppa:aslatter/ppa -y
sudo apt update
sudo apt install alacritty
```

## Fuente requerida (Nerd Font)

Descargar **Meslo Nerd Font** desde [Nerd Fonts Releases](https://github.com/ryanoasis/nerd-fonts/releases) e instalarla en `~/.local/share/fonts/` (o `~/.fonts/`):

```bash
fc-cache -fv
```

## Restaurar o respaldar configuración

```bash
# Restaurar configuración (copia alacritty.toml a ~/.config/alacritty/alacritty.toml)
make install

# Respaldar configuración actual al repositorio
make backup
```
