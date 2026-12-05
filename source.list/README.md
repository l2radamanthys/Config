# Repositorios APT (`sources.list` y `sources.list.d`)

Respaldo de fuentes de paquetes de Ubuntu y referencia de los repositorios de terceros activos en el equipo (**Ubuntu 24.04.5 LTS — Noble Numbat**).

## Archivos incluidos

| Archivo | Destino | Descripción |
| :--- | :--- | :--- |
| `ubuntu.sources` | `/etc/apt/sources.list.d/ubuntu.sources` | Formato moderno **DEB822** de Ubuntu 24.04 (`noble`, `noble-updates`, `noble-security` con `main restricted universe multiverse`). |
| `source.list-main` | `/etc/apt/sources.list` | Respaldo histórico en formato clásico. |

## Repositorios y PPAs activos en el equipo

Además de los repositorios oficiales de Ubuntu, el equipo utiliza las siguientes fuentes en `/etc/apt/sources.list.d/`:

- **Editores / IDEs**: `vscode.sources`, `cursor.sources`, `neovim-ppa-ubuntu-stable-noble.sources`, `antigravity.list` (ver carpeta `Antigravity IDE`).
- **Terminales y escritorio**: `warpdotdev.list`, `aslatter-ubuntu-ppa-noble.sources` (Alacritty), `gottcode-ubuntu-gcppa-noble.sources` (Whisker Menu), `hluk-ubuntu-copyq-noble.sources` (CopyQ), `ubuntuhandbook1-ubuntu-conkymanager2-noble.sources` (Conky Manager 2).
- **Navegadores y apps**: `brave-browser-release.list`, `google-chrome.sources`, `google-earth-pro.list`, `dropbox.list`, `kong-insomnia.list`, `freecad-maintainers-ubuntu-freecad-daily-noble.sources`.
- **Desarrollo y DB**: `docker.list`, `nodesource.sources`, `pgdg.list` (PostgreSQL).
- **Sistema y drivers**: `graphics-drivers-ubuntu-ppa-noble.sources` (NVIDIA), `danielrichter2007-ubuntu-grub-customizer-noble.sources`, `savoury1-ubuntu-ffmpeg4-noble.sources`, `slimbook-ubuntu-slimbook-noble.sources`.

## Restaurar fuentes oficiales (Ubuntu 24.04)

```bash
sudo cp ubuntu.sources /etc/apt/sources.list.d/ubuntu.sources
sudo apt update
```
