# Herramientas de IA y Agentes CLI

Documentación de las herramientas de IA instaladas localmente en el equipo (modelos locales y agentes CLI).

> **Seguridad:** Ninguna API key, token de sesión ni historial de conversaciones se respalda en este repositorio.

## 1. Ollama (Modelos LLM locales)

Instalación oficial en Linux (con aceleración GPU NVIDIA RTX 4060):

```bash
curl -fsSL https://ollama.com/install.sh | sh
```

Comandos útiles:

```bash
# Verificar servicio
systemctl status ollama

# Listar modelos descargados
ollama list

# Descargar y ejecutar un modelo
ollama run llama3.2
```

## 2. OpenCode

Agente de código en terminal instalado en `~/.opencode/bin` (añadido al `PATH` en `~/.zshrc`).

- Configuración incluida: `opencode/opencode.jsonc` → destino `~/.config/opencode/opencode.jsonc`.

```bash
# Instalar OpenCode
curl -fsSL https://opencode.ai/install | bash

# Restaurar configuración
mkdir -p ~/.config/opencode
cp opencode/opencode.jsonc ~/.config/opencode/opencode.jsonc
```

## 3. Antigravity CLI y Claude Code

- **Antigravity CLI**: instalado en `~/.local/bin` (añadido en `~/.zshrc`, `~/.bashrc` y `~/.profile`). Ver también [`../Antigravity IDE/`](../Antigravity%20IDE/).
- **Claude Code**: cliente CLI configurado localmente en `~/.claude` (requiere autenticación propia al restaurar en un equipo nuevo).

## 4. Clientes de escritorio (Snap)

En el equipo también se encuentran instalados como Snap:

```bash
sudo snap install gemini-desktop
sudo snap install deepseek-desktop
```
