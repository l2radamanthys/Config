# Git

Configuración global de Git y plantilla de configuración SSH para repositorios múltiples.

## Archivos incluidos

| Archivo | Destino | Descripción |
| :--- | :--- | :--- |
| `.gitconfig` | `~/.gitconfig` | Configuración global de Git para Linux (identidad, `credential.helper = store`, `pull.rebase = false`, `init.defaultBranch = main`, `core.editor = vim`). |
| `.gitconfig-win` | `%USERPROFILE%\.gitconfig` | Variante histórica para Windows. |
| `config` | `~/.ssh/config` | Alias de hosts SSH (por ejemplo `bitbucket_enjambre` y `tablero.duckdns.org`) con `ForwardAgent` y `AddKeysToAgent`. |

## Instalación

```bash
sudo apt update
sudo apt install git gitg git-gui diffuse
```

## Restaurar configuración

### 1. Configuración de Git

```bash
cp .gitconfig ~/.gitconfig
```

### 2. Claves y configuración SSH

Copiar las claves privadas/públicas en `~/.ssh` (no versionadas en este repositorio por seguridad) y copiar el archivo `config`:

```bash
mkdir -p ~/.ssh
cp config ~/.ssh/config

chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_rsa ~/.ssh/rq_enjambre
chmod 644 ~/.ssh/known_hosts ~/.ssh/config
```

## Uso con hosts SSH personalizados

Con los alias definidos en `~/.ssh/config`, se puede clonar utilizando claves específicas por cuenta:

```bash
git clone git@bitbucket_enjambre:spiderventures/spider-backend.git
git clone git@bitbucket_enjambre:spiderventures/spider-frontend.git
```
