# MIME Types y Aplicaciones por Defecto

Asociaciones de tipos MIME del usuario (`mimeapps.list`) e ícono/tipo MIME personalizado para archivos de Jupyter Notebook (`.ipynb`).

## Archivos incluidos

| Archivo | Destino | Descripción |
| :--- | :--- | :--- |
| `mimeapps.list` | `~/.config/mimeapps.list` | Asociaciones actuales de aplicaciones por defecto (ReText, Inkscape, VS Code, Eye of GNOME, gThumb, File Roller, Insomnia, Mousepad, etc.). |
| `ipynb.xml` | `/usr/share/mime/packages/ipynb.xml` | Definición MIME para archivos `.ipynb`. |
| `ipynb-icon.svg` / `ipynb-icon-black.svg` | `/usr/share/pixmaps/ipynb-icon.svg` | Íconos vectoriales para notebooks de Jupyter. |

## Restaurar asociaciones de aplicaciones del usuario

```bash
cp mimeapps.list ~/.config/mimeapps.list
```

## Instalar tipo MIME e ícono para Jupyter Notebook (`.ipynb`)

```bash
sudo cp ipynb.xml /usr/share/mime/packages/ipynb.xml
sudo cp ipynb-icon.svg /usr/share/pixmaps/ipynb-icon.svg
sudo update-mime-database /usr/share/mime
```

## Respaldar asociaciones actuales

```bash
cp ~/.config/mimeapps.list ./mimeapps.list
```
