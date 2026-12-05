# CopyQ

Configuración del gestor avanzado de portapapeles [CopyQ](https://hluk.github.io/CopyQ/).

## Archivos incluidos

- `copyq.conf`: opciones generales (pestaña principal `&portapapeles`).
- `copyq-commands.ini`: comandos de menú configurados (`Fijar`, `Desfijar`, etiquetar como `Importante`, añadir/quitar etiquetas).

> **Seguridad:** Los archivos `.dat` del historial del portapapeles **nunca** se respaldan en este repositorio porque pueden contener contraseñas, tokens o datos sensibles copiados.

## Instalación en Ubuntu 24.04

```bash
sudo add-apt-repository ppa:hluk/copyq
sudo apt update
sudo apt install copyq
```

## Restaurar o respaldar configuración

```bash
# Restaurar (cerrar CopyQ antes de copiar)
mkdir -p ~/.config/copyq
cp copyq.conf copyq-commands.ini ~/.config/copyq/

# Respaldar
cp ~/.config/copyq/copyq.conf ./copyq.conf
cp ~/.config/copyq/copyq-commands.ini ./copyq-commands.ini
```
