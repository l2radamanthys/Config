# NVM (Node Version Manager)

Guía de instalación y gestión de múltiples versiones de **Node.js** con [nvm](https://github.com/nvm-sh/nvm).

## Instalación en Ubuntu / Linux

```bash
sudo apt update
sudo apt install curl
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
```

Recargar la shell (o abrir una nueva pestaña). La carga automática de `nvm` ya está incluida en `zsh/.zshrc` y `zsh/.bashrc`:

```bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
```

## Versiones de Node instaladas en el equipo

Versiones actualmente presentes en `~/.nvm/versions/node`:

- `v24.9.0`
- `v22.19.0` *(activa / LTS por defecto)*
- `v20.19.5` *(LTS)*
- `v18.18.0`
- Versiones legacy mantenidas para proyectos antiguos: `v16.20.2`, `v14.18.1`, `v14.17.6`, `v12.18.0`

### Instalar y configurar alias

```bash
nvm install 22
nvm install 20
nvm install 24

nvm alias default 22
```

## Comandos frecuentes

```bash
# Listar versiones instaladas
nvm ls

# Cambiar de versión en la sesión actual
nvm use 22

# Instalar gestores de paquetes globales
corepack enable        # habilita yarn / pnpm
npm install -g yarn
```

> **Nota:** `nvm use <versión>` aplica solo a la pestaña/sesión actual. Para cambiar la versión predeterminada en nuevas terminales usa `nvm alias default <versión>`.
