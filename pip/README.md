# pip (`python3-pip`)

Instalación y uso básico de `pip` en Ubuntu 24.04 LTS.

## Instalación

```bash
sudo apt update
sudo apt install python3-pip python3-venv
```

## Uso recomendado en Ubuntu 24.04 (PEP 668)

Ubuntu 24.04 protege el entorno global de Python (`externally-managed-environment`). Se recomienda instalar paquetes dentro de un entorno virtual o usar `uv` / `pipx`:

```bash
# Entorno virtual por proyecto
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip

# Herramientas CLI globales aisladas
sudo apt install pipx
pipx ensurepath
```
