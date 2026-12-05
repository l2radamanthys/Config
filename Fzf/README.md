# Fzf (Fuzzy Finder)

Configuración e integración de [fzf](https://github.com/junegunn/fzf) para búsqueda interactiva en terminal (archivos, directorios e historial de comandos) en Zsh y Bash.

## Archivos incluidos

- `.fzf.zsh`: integración con Zsh (`PATH`, autocompletado y atajos de teclado).
- `.fzf.bash`: integración con Bash (usa `eval "$(fzf --bash)"`).
- `Makefile`: automatización de instalación, respaldo y comparación.

## Instalación

```bash
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install
```

## Restaurar o respaldar configuración

```bash
# Restaurar al HOME
make install

# Respaldar desde HOME al repositorio
make backup
```

## Atajos principales

- `Ctrl + R`: buscar en el historial de comandos.
- `Ctrl + T`: buscar archivos en el directorio actual e insertar su ruta.
- `Alt + C`: navegar rápidamente a un subdirectorio (`cd`).
