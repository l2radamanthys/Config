# Audacious

Configuración y preajustes de ecualizador para el reproductor de audio ligero **Audacious**.

## Archivos incluidos

- `config`: preferencias generales (`shuffle=TRUE`, interfaz GTK maximizada, PipeWire volumen 100%, skin `Debian`, carpeta por defecto `~/Música`).
- `eq.preset`: preajustes personalizados del ecualizador.

## Instalación en Ubuntu

```bash
sudo apt update
sudo apt install audacious audacious-plugins
```

## Restaurar o respaldar configuración

```bash
# Restaurar (cerrar Audacious antes de copiar)
mkdir -p ~/.config/audacious
cp config ~/.config/audacious/config
cp eq.preset ~/.config/audacious/eq.preset

# Respaldar
cp ~/.config/audacious/config ./config
```
