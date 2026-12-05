# ReText

Configuración del editor y visor de Markdown [ReText](https://github.com/retext-project/retext) con hoja de estilos estilo GitHub.

## Archivos incluidos

- `ReText.conf`: configuración actual (resaltado de línea actual, numeración de líneas, renderizador WebEngine de Chromium habilitado, esquema de colores y hoja de estilo `github-theme.css`). *Nota: se omite `recentFileList` para no exponer rutas locales de proyectos.*
- `github-theme.css`: tema CSS estilo GitHub para la vista previa de Markdown.

> ReText 8 usa la opción `useWebEngine=true`. El antiguo `useWebKit` ya no se reconoce y la hoja de estilos no se aplicaría con el renderizador básico.

## Instalación en Ubuntu

```bash
sudo add-apt-repository universe
sudo apt update
sudo apt install retext
```

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/"ReText project"
cp ReText.conf ~/.config/"ReText project"/ReText.conf

# Respaldar (excluyendo historial de archivos recientes)
grep -v '^recentFileList=' ~/.config/"ReText project"/ReText.conf > ./ReText.conf
```

> **Nota:** `ReText.conf` apunta a `styleSheet=/home/ricardo/Workspace/Config/retext/github-theme.css`. Si clonas este repositorio en otra ruta, actualiza esa línea.

## Temas adicionales

```bash
git clone git@github.com:a-mt/retext-themes.git
```
