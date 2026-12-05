# Python y Entornos Modernos (`uv`, `venv`, `deadsnakes`)

Guía para gestionar versiones de Python y entornos virtuales en Ubuntu 24.04 LTS (que incluye **Python 3.12** de serie).

## 1. Herramienta recomendada actual: `uv`

El equipo cuenta con [uv](https://docs.astral.sh/uv/) instalado en `~/.local/bin/uv` para gestionar versiones de Python, entornos virtuales y dependencias de forma ultrarrápida:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Comandos habituales:

```bash
# Instalar una versión específica de Python
uv python install 3.12 3.13

# Crear un entorno virtual y activar
uv venv
source .venv/bin/activate

# Instalar dependencias / herramientas CLI aisladas
uv pip install -r requirements.txt
uv tool install ruff
```

## 2. Paquetes base de Ubuntu (`python3`, `venv`, `pip`)

```bash
sudo apt update
sudo apt install python3 python3-pip python3-venv python3-dev build-essential
```

## 3. Instalar versiones adicionales vía PPA `deadsnakes`

```bash
sudo add-apt-repository ppa:deadsnakes/ppa
sudo apt update
sudo apt install python3.11 python3.11-venv python3.11-dev
```

## 4. Compilar Python desde fuentes (referencia)

Dependencias de compilación en Ubuntu 24.04:

```bash
sudo apt install build-essential libssl-dev zlib1g-dev \
  libbz2-dev libreadline-dev libsqlite3-dev libncursesw5-dev \
  xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev
```

Descargar la versión requerida desde <https://www.python.org/downloads/> y compilar con `altinstall` para no sobrescribir el Python del sistema:

```bash
cd /opt
sudo wget https://www.python.org/ftp/python/3.12.8/Python-3.12.8.tgz
sudo tar xzf Python-3.12.8.tgz
cd Python-3.12.8
sudo ./configure --enable-optimizations
sudo make -j"$(nproc)" altinstall
```
