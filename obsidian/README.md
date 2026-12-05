# Obsidian

Guía de instalación de [Obsidian](https://obsidian.md/) en Ubuntu / Linux para gestión de notas en Markdown.

## Instalación en Ubuntu

### Opción 1: Paquete `.deb` oficial (recomendado)

Descargar la última versión `.deb` desde la documentación oficial:

- <https://help.obsidian.md/Getting+started/Download+and+install+Obsidian#Install+Obsidian+on+Linux>
- <https://github.com/obsidianmd/obsidian-releases/releases>

Instalar con:

```bash
sudo apt install ./obsidian_*_amd64.deb
```

### Opción 2: Flatpak

```bash
flatpak install flathub md.obsidian.Obsidian
```

## Ubicación de configuración

- Configuración global de la app: `~/.config/obsidian/`
- Configuración específica de cada bóveda (plugins, temas, atajos): `<ruta-del-vault>/.obsidian/`
