# Zsh, Bash y Aliases

Configuración principal de la shell del equipo (`Zsh` con [Oh My Zsh](https://ohmyz.sh/) y tema `blokkzh`), además de respaldo de `.bashrc`, `.profile` y `.my_aliases`.

## Archivos incluidos

| Archivo | Destino en el sistema | Descripción |
| :--- | :--- | :--- |
| `.zshrc` | `~/.zshrc` | Configuración principal de Zsh (Oh My Zsh, tema `blokkzh`, `nvm`, `fzf`, Android SDK, `opencode`, `~/.npm-global/bin` y `~/.local/bin`). |
| `.bashrc` | `~/.bashrc` | Configuración de Bash (`nvm`, `fzf`, Android Studio, `~/.npm-global/bin`, `~/.local/bin`). |
| `.my_aliases` | `~/.my_aliases` | Aliases personalizados (navegación, `git`, gestión de paquetes, utilidades de sistema y backups rápidos con prefijo `,`). |
| `.profile` | `~/.profile` | Variables de entorno de sesión de inicio (`PATH` para `~/bin` y `~/.local/bin`). |
| `themes/blokkzh.zsh-theme` | `~/.oh-my-zsh/custom/themes/blokkzh.zsh-theme` | Tema personalizado de prompt para Oh My Zsh. |

## Instalación desde cero

### 1. Instalar Zsh y dependencias

```bash
sudo apt update
sudo apt install zsh curl wget git
```

### 2. Definir Zsh como shell por defecto

```bash
chsh -s "$(which zsh)"
```

> **Nota:** Cierra sesión y vuelve a iniciarla para que el cambio surta efecto.

### 3. Instalar Oh My Zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### 4. Instalar fuentes Nerd Font / Powerline

El tema `blokkzh` requiere íconos de Powerline/Nerd Fonts (recomendadas: **MesloLGL Nerd Font** o **Hack Nerd Font**):

```bash
# Opción 1: Descargar desde GitHub Releases (https://github.com/ryanoasis/nerd-fonts/releases)
# Descomprimir en ~/.local/share/fonts/ y actualizar caché:
fc-cache -fv

# Opción 2: Fuentes Powerline clásicas
git clone https://github.com/powerline/fonts.git --depth=1
cd fonts && ./install.sh
```

### 5. Instalar el tema `blokkzh`

El tema ya está respaldado en `themes/blokkzh.zsh-theme` y se instala con `make install`. También puede descargarse desde el repositorio original:

```bash
curl -O https://raw.githubusercontent.com/KorvinSilver/blokkzh/master/blokkzh-downloader.zsh \
  && zsh blokkzh-downloader.zsh "$ZSH_CUSTOM" \
  && rm blokkzh-downloader.zsh
```

Más temas externos: <https://github.com/ohmyzsh/ohmyzsh/wiki/External-themes>

## Restaurar o respaldar configuración

Desde esta carpeta (`zsh/`):

```bash
# Restaurar al HOME del usuario
make install

# Respaldar cambios actuales del equipo hacia el repositorio
make backup

# Comparar diferencias visualmente con diffuse
make diff_config
make diff_alias
make diff_bashrc
```

## Aliases útiles en `.my_aliases`

Algunos atajos destacados incluidos (todos los prefijados con `,` se pueden buscar con `,i <texto>`):

- `,backup-zshrc` / `,restore-zshrc`: respaldar o restaurar `~/.zshrc`.
- `,backup-alias` / `,restore-alias`: respaldar o restaurar `~/.my_aliases`.
- `,port-list`: listar puertos en escucha (`lsof`).
- `,battery`: consultar estado y porcentaje de batería.
- `,bt-off` / `,bluetooth-off`: desactivar Bluetooth con `rfkill`.
- `,disk`, `,d`, `,l`, `,la`, `,t`, `,s`: utilidades de listado y disco.
