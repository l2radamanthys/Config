# Config — Dotfiles y Guías de Configuración del Equipo

Repositorio central con las configuraciones, dotfiles, scripts y guías de instalación del entorno de trabajo personal.

## Entorno actual de referencia

- **Sistema operativo**: Ubuntu 24.04.5 LTS (*Noble Numbat*)
- **Entorno de escritorio**: XFCE4 (`Yaru-blue`, íconos `Vimix-Beryl`, fuente `SF Pro Text`)
- **Shell principal**: Zsh + Oh My Zsh (tema `blokkzh`) + `fzf`
- **Hardware de referencia**: Portátil Acer Predator (Intel Core i9 — 24 hilos, NVIDIA GeForce RTX 4060 Laptop GPU)

---

## Índice de configuraciones

### Shell, Git y Terminales

| Carpeta | Contenido principal |
| :--- | :--- |
| [`zsh/`](zsh/) | `.zshrc`, `.bashrc`, `.profile`, `.my_aliases`, tema `blokkzh.zsh-theme` y `Makefile` (`install` / `backup`). |
| [`Fzf/`](Fzf/) | Integración de `fzf` para Zsh (`.fzf.zsh`) y Bash (`.fzf.bash`) con `Makefile`. |
| [`git/`](git/) | `.gitconfig` global, `.gitconfig-win` y plantilla de `~/.ssh/config`. |
| [`alacritty/`](alacritty/) | `alacritty.toml` (transparencia, `MesloLGL Nerd Font`) y `Makefile`. |
| [`warp-terminal/`](warp-terminal/) | `settings.toml` y `keybindings.yaml` para Warp Terminal. |
| [`xfce-terminal/`](xfce-terminal/) | `xfce4-terminal.xml` (xfconf Ubuntu 24.04) y colección de `colorschemes` Base16. |
| [`lxterminal/`](lxterminal/) | `lxterminal.conf` (fuente `Source Code Pro 12`, paleta VGA y atajos). |

### IDEs y Editores

| Carpeta | Contenido principal |
| :--- | :--- |
| [`Visual Studio Code/`](Visual%20Studio%20Code/) | `settings.json`, `keybindings.json`, `extensions.txt` y `Makefile`. |
| [`Antigravity IDE/`](Antigravity%20IDE/) | `settings.json`, `keybindings.json`, `extensions.txt`, script `update_antigravity.sh` y guía APT. |
| [`Cursor/`](Cursor/) | `settings.json`, `keybindings.json` y `extensions.txt`. |
| [`NeoVim/`](NeoVim/) | `init.vim`, `init-win.vim`, `autoload/`, `colors/`, `my_snippets/` y `Makefile`. |
| [`Vim/`](Vim/) | `.vimrc`, snippets y esquemas de colores (`kolor`, `rDark`). |
| [`retext/`](retext/) | `ReText.conf` y hoja de estilos `github-theme.css` para Markdown. |
| [`obsidian/`](obsidian/) | Guía de instalación de Obsidian en Ubuntu. |
| [`Jupyter/`](Jupyter/) | Tema oscuro `Wyrven Dark` (`custom.css`) y configuración de Notebook/Lab. |

### Escritorio XFCE4 y Utilidades

| Carpeta | Contenido principal |
| :--- | :--- |
| [`xfce4-desktop/`](xfce4-desktop/) | Respaldos `xfconf/*.xml` (apariencia, `xfwm4`, atajos, panel, energía, notificaciones), `helpers.rc` y `Thunar/uca.xml`. |
| [`conky/`](conky/) | Perfiles `conkyrc_predator` (actual i9 + RTX 4060), `conkyrc_notebook`, `conkyrc_pc` y `Makefile`. |
| [`Flameshot/`](Flameshot/) | `flameshot.ini` y guía de atajo en XFCE. |
| [`copyq/`](copyq/) | `copyq.conf` y comandos personalizados `copyq-commands.ini`. |
| [`Autokey/`](Autokey/) | Frases personalizadas `My Phrases/` (`Super + ,` → `<`, `Super + .` → `>`). |
| [`Audacious/`](Audacious/) | `config` y preajustes de ecualizador `eq.preset`. |
| [`mime-types/`](mime-types/) | `mimeapps.list` actual e ícono/MIME para `.ipynb`. |
| [`pcmanfm/`](pcmanfm/) | Configuración de PCManFM (`default/pcmanfm.conf`). |
| [`brave/`](brave/) | Instalación oficial APT de Brave Browser. |
| [`dropbox/`](dropbox/) | Instalación de Dropbox y enlace simbólico. |

### Desarrollo, IA, Bases de Datos y DevOps

| Carpeta | Contenido principal |
| :--- | :--- |
| [`ai-tools/`](ai-tools/) | Ollama, OpenCode (`opencode.jsonc`), Antigravity CLI, Claude Code y clientes de escritorio. |
| [`Docker/`](Docker/) | Instalación de Docker Engine y Compose v2 en Ubuntu 24.04. |
| [`nvm/`](nvm/) | Gestión de versiones de Node.js (`v18`, `v20`, `v22` LTS, `v24`). |
| [`python/`](python/) y [`pip/`](pip/) | Gestión de Python 3.12+, `uv`, `venv`, `pipx` y PPA `deadsnakes`. |
| [`postgres/`](postgres/) | PostgreSQL vía repositorio oficial PGDG y administración con `systemctl`. |
| [`redis/`](redis/) | Instalación y servicio `redis-server`. |
| [`mongodb/`](mongodb/) | Instalación de MongoDB 8.0 en Ubuntu 24.04. |
| [`Insomnia/`](Insomnia/) y [`postman/`](postman/) | Clientes REST / GraphQL. |
| [`ffmpeg4/`](ffmpeg4/) | Instalación de FFmpeg. |

### Hardware y Sistema

| Carpeta | Contenido principal |
| :--- | :--- |
| [`hardware/acer-predator/`](hardware/acer-predator/) | Script `enable-acer-predator-fans.sh` para activar `acer_wmi` (`predator_v4`) y tecla Turbo. |
| [`nvidia-drives/`](nvidia-drives/) | Drivers NVIDIA (serie 595 / RTX 4060) y CUDA keyring para Ubuntu 24.04. |
| [`source.list/`](source.list/) | `ubuntu.sources` (formato DEB822 de Ubuntu 24.04) e inventario de repositorios/PPAs activos. |
| [`grub/`](grub/) | Recuperación de GRUB UEFI, `grub-customizer` y tema Fallout. |
| [`ssh/`](ssh/) | Generación de claves SSH Ed25519, permisos y `ssh-agent`. |

### Configuraciones históricas / archivo

Se conservan por referencia proyectos o herramientas anteriores: `AdobeReader/`, `Ansible/`, `aptana/`, `atom/`, `AutoHotkeys/`, `bluej/`, `geany/`, `gedit/`, `LAMP/`, `leafpad/`, `Libre Oficce/`, `navegadores/`, `ninjaide/`, `openbox/`, `remarkable/`, `slack/`, `Spotifiy/`, `Sublime Text 2/`, `sublime-text-3/`, `tint2/`, `virtualenv/`, `VStudio/`.

---

## Instalación rápida en un equipo nuevo (Ubuntu 24.04 LTS)

### 1. Paquetes base (APT)

```bash
sudo apt update && sudo apt install -y \
  git diffuse curl wget build-essential \
  zsh fzf silversearcher-ag tree \
  vim neovim \
  zip unzip p7zip-full unrar xarchiver \
  xfce4 xfce4-goodies xfce4-whiskermenu-plugin thunar-archive-plugin \
  xfce4-terminal lxterminal \
  flameshot copyq autokey-gtk conky-all lm-sensors \
  retext pcmanfm eog gthumb audacious \
  gimp inkscape krita font-manager filezilla \
  python3-pip python3-venv python3-dev \
  ubuntu-restricted-extras
```

### 2. Aplicaciones vía Snap y Flatpak

```bash
# Snap
sudo snap install postman telegram-desktop freecad pick-colour-picker
sudo snap install gemini-desktop deepseek-desktop

# Flatpak (Flathub)
flatpak install flathub org.nickvision.tubeconverter
```

### 3. Fuentes recomendadas

- **Nerd Fonts** (terminal, `blokkzh`, NeoVim y editores): descargar **Hack Nerd Font** y **Meslo Nerd Font** desde <https://github.com/ryanoasis/nerd-fonts/releases>.
- **SF Pro** (interfaz XFCE): ver [`xfce4-desktop/README.md`](xfce4-desktop/README.md).
- **Fuentes del sistema**:

```bash
sudo apt install -y \
  ttf-mscorefonts-installer \
  fonts-cantarell \
  fonts-hack \
  fonts-firacode \
  fonts-dejavu \
  lmodern
```

Después de copiar fuentes manuales a `~/.local/share/fonts/`, regenerar la caché:

```bash
fc-cache -fv
```

---

## Política de seguridad

Este repositorio **excluye deliberadamente** archivos con credenciales, claves privadas o historiales personales:
- Claves SSH privadas (`~/.ssh/id_*`, `*.pem`, `*.ppk`)
- Tokens de MCP (`~/.config/Code/User/mcp.json`) y configuraciones de `rclone`
- Historiales de portapapeles (`~/.config/copyq/*.dat`), de shell (`~/.zsh_history`) y listas de archivos recientes privados
- Archivos de sesión de navegador o cuentas (`user_preferences.json` de Warp, etc.)
