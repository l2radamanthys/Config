# Flameshot

Configuración de [Flameshot](https://flameshot.org/), herramienta de capturas de pantalla con anotaciones.

## Configuración actual (`flameshot.ini`)

- **Opacidad de contraste**: `188`
- **Color de dibujo**: `#ff0000` (rojo)
- **Tamaño de fuente**: `5`
- **Grosor de trazo**: `4`
- **Directorio de guardado por defecto**: `~/Imágenes`

## Instalación en Ubuntu

```bash
sudo apt update
sudo apt install flameshot
```

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/flameshot
cp flameshot.ini ~/.config/flameshot/flameshot.ini

# Respaldar
cp ~/.config/flameshot/flameshot.ini ./flameshot.ini
```

## Atajo recomendado en XFCE

En **Configuración → Teclado → Atajos de aplicación**, agregar el comando `flameshot gui` asociado a la tecla `Print` (o `Shift + Print`).
