# LXTerminal

Configuración ligera para `lxterminal` (también utilizada como terminal externa en VS Code).

## Configuración actual (`lxterminal.conf`)

- **Fuente**: `Source Code Pro 12`
- **Esquema de colores**: paleta `VGA` sobre fondo negro (`rgb(0,0,0)`) y texto gris claro (`rgb(170,170,170)`).
- **Cursor**: subrayado y parpadeante (`cursorunderline=true`, `cursorblinks=true`).
- **Atajos**: `Ctrl+Shift+C/V` para copiar/pegar, `Ctrl+Shift+T/W` para pestañas, `Ctrl+Shift+N/Q` para ventanas.

## Instalación

```bash
sudo apt update
sudo apt install lxterminal
```

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/lxterminal
cp lxterminal.conf ~/.config/lxterminal/lxterminal.conf

# Respaldar
cp ~/.config/lxterminal/lxterminal.conf ./lxterminal.conf
```
