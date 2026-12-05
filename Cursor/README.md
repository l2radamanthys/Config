# Cursor

Configuración de usuario, atajos de teclado y listado de extensiones para [Cursor](https://www.cursor.com/) en Ubuntu.

## Archivos incluidos

| Archivo | Destino en Linux | Descripción |
| :--- | :--- | :--- |
| `settings.json` | `~/.config/Cursor/User/settings.json` | Preferencias del editor (tema `Visual Studio Dark`, fuente `Hack` tamaño `15`, Prettier, Black, djLint, Peacock, exclusiones). |
| `keybindings.json` | `~/.config/Cursor/User/keybindings.json` | Atajos personalizados (`Ctrl+Shift+Alt+S` para `python.sortImports`). |
| `extensions.txt` | — | Listado de extensiones instaladas en `~/.cursor/extensions`. |

## Instalación en Ubuntu

Descargar el paquete `.deb` o AppImage desde <https://www.cursor.com/downloads>. En Ubuntu 24.04 el paquete `.deb` añade el repositorio `/etc/apt/sources.list.d/cursor.sources` para actualizaciones automáticas con `apt`.

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/Cursor/User
cp settings.json ~/.config/Cursor/User/settings.json
cp keybindings.json ~/.config/Cursor/User/keybindings.json

# Instalar extensiones
xargs -n 1 cursor --install-extension < extensions.txt

# Respaldar
cp ~/.config/Cursor/User/settings.json ./settings.json
cp ~/.config/Cursor/User/keybindings.json ./keybindings.json
```
