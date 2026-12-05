# Jupyter Notebook & JupyterLab

Configuración y tema oscuro personalizado **Wyrven Dark** (`custom/custom.css`) para Jupyter Notebook y ajustes de JupyterLab.

## Archivos incluidos

- `jupyter_notebook_config.py`: configuración base de Jupyter Notebook.
- `custom/custom.css`: hoja de estilos **Wyrven Dark**.
- `lab/`: ajustes de usuario y workspaces de JupyterLab.
- `Makefile`: automatización de copia.

## Restaurar tema y configuración

```bash
mkdir -p ~/.jupyter/custom
cp custom/custom.css ~/.jupyter/custom/custom.css
cp jupyter_notebook_config.py ~/.jupyter/jupyter_notebook_config.py
```

> Ver también [`../mime-types/`](../mime-types/) para instalar el tipo MIME e ícono de archivos `.ipynb`.
