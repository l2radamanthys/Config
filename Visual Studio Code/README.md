# Visual Studio Code

Configuración de usuario, atajos de teclado y lista de extensiones de Visual Studio Code.

## Archivos incluidos

| Archivo | Destino en Linux | Descripción |
| :--- | :--- | :--- |
| `settings.json` | `~/.config/Code/User/settings.json` | Preferencias actuales del editor (fuente `Hack`, tema `Dark Modern`, íconos `material-icon-theme`, Prettier, Black, djLint, Pylance, exclusiones de archivos/búsqueda, reglas de `fileNesting`, colores favoritos de Peacock). |
| `keybindings.json` | `~/.config/Code/User/keybindings.json` | Atajos personalizados (`Ctrl+Shift+Alt+S` para `python.sortImports`). |
| `extensions.txt` | — | Listado completo de extensiones instaladas en el equipo. |
| `settings.json.old` | — | Respaldo histórico anterior. |
| `Makefile` | — | Comandos para instalar, respaldar y reinstalar extensiones. |

> **Seguridad:** El archivo `mcp.json` no se respalda en este repositorio por contener tokens de autorización locales.

## Instalación en Ubuntu

### Opción 1: Repositorio oficial APT (recomendado)

Descargar el paquete `.deb` desde <https://code.visualstudio.com/download> e instalarlo (registra automáticamente `/etc/apt/sources.list.d/vscode.sources`):

```bash
sudo apt install ./code_*.deb
```

### Opción 2: Snap

```bash
sudo snap install --classic code
```

## Restaurar o respaldar configuración

```bash
# Copiar settings.json y keybindings.json
make install

# Instalar todas las extensiones listadas
make install-extensions

# Respaldar configuración y extensiones actuales hacia el repo
make backup
```

Alternativamente se puede activar **Settings Sync** desde `Archivo → Preferencias → Turn On Settings Sync`.

### Rutas de configuración por SO

- **Linux**: `~/.config/Code/User`
- **Windows**: `%APPDATA%\Code\User`
