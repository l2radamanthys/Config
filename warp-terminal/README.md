# Warp Terminal

Configuración de [Warp Terminal](https://www.warp.dev/) para Linux (Ubuntu 24.04).

## Archivos incluidos

- `settings.toml`: preferencias generales del terminal (perfil por defecto, input `classic`, `honor_ps1 = true`, notificaciones, Warp Drive y reglas de seguridad del agente).
- `keybindings.yaml`: atajos de teclado personalizados.

> **Seguridad:** No se incluye `user_preferences.json` en el repositorio ya que contiene estado de sesión y preferencias sincronizadas con la cuenta.

## Instalación en Ubuntu (APT oficial)

```bash
sudo apt-get install wget gpg
wget -qO- https://releases.warp.dev/linux/keys/warp.asc | gpg --dearmor > warpdotdev.gpg
sudo install -D -o root -g root -m 644 warpdotdev.gpg /etc/apt/keyrings/warpdotdev.gpg
sudo sh -c 'echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/warpdotdev.gpg] https://releases.warp.dev/linux/deb stable main" > /etc/apt/sources.list.d/warpdotdev.list'
rm -f warpdotdev.gpg
sudo apt update && sudo apt install warp-terminal
```

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/warp-terminal
cp settings.toml keybindings.yaml ~/.config/warp-terminal/

# Respaldar
cp ~/.config/warp-terminal/settings.toml ./settings.toml
cp ~/.config/warp-terminal/keybindings.yaml ./keybindings.yaml
```
