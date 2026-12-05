# Antigravity IDE

Guía de instalación, actualización y respaldo de configuración para **Antigravity IDE** en Ubuntu 24.04.

## Archivos incluidos

| Archivo | Destino / Uso | Descripción |
| :--- | :--- | :--- |
| `settings.json` | `~/.config/Antigravity IDE/User/settings.json` | Configuración de usuario (fuente `Hack` tamaño `16`, `material-icon-theme`, formatters Prettier/Black/djLint, exclusiones, `fileNesting`). |
| `keybindings.json` | `~/.config/Antigravity IDE/User/keybindings.json` | Atajos personalizados (`Ctrl+Shift+Alt+S` para ordenar imports en Python). |
| `extensions.txt` | — | Listado de extensiones instaladas en `~/.antigravity-ide/extensions`. |
| `update_antigravity.sh` | Script ejecutable | Instala o actualiza Antigravity IDE desde `~/Descargas/Antigravity IDE.tar.gz` en `/opt/antigravity`, configura permisos SUID de `chrome-sandbox`, actualiza `/usr/local/bin/antigravity` y genera el lanzador `.desktop`. |
| `Makefile` | — | Atajos `make install` y `make backup` para las preferencias de usuario. |

## Instalación vía repositorio APT

```bash
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://us-central1-apt.pkg.dev/doc/repo-signing-key.gpg | \
  sudo gpg --dearmor --yes -o /etc/apt/keyrings/antigravity-repo-key.gpg

echo "deb [signed-by=/etc/apt/keyrings/antigravity-repo-key.gpg] https://us-central1-apt.pkg.dev/projects/antigravity-auto-updater-dev/ antigravity-debian main" | \
  sudo tee /etc/apt/sources.list.d/antigravity.list > /dev/null

sudo apt update
sudo apt install antigravity
```

## Actualización manual desde tarball (`.tar.gz`)

Si se descarga un paquete manual `Antigravity IDE.tar.gz` en `~/Descargas/`:

```bash
./update_antigravity.sh
```

El script se encarga de:
1. Detener instancias activas de Antigravity IDE.
2. Reemplazar `/opt/antigravity`.
3. Ajustar permisos de `chrome-sandbox` (`4755`, requerido en Ubuntu 24.04).
4. Actualizar el enlace simbólico `/usr/local/bin/antigravity` y `/usr/share/applications/antigravity.desktop`.

## Restaurar o respaldar preferencias

```bash
# Restaurar configuración de usuario
make install

# Respaldar cambios actuales del equipo
make backup
```
