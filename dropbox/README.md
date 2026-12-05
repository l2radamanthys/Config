# Dropbox

Instalación y enlace simbólico de **Dropbox** en Ubuntu.

## Instalación

Descargar el paquete `.deb` oficial desde <https://www.dropbox.com/install-linux> e instalar con:

```bash
sudo apt install ./dropbox_*.deb
```

## Enlace simbólico (cuentas corporativas / carpeta renombrada)

Si Dropbox sincroniza en una carpeta con el nombre de la organización, crear el enlace simbólico en `~/Dropbox`:

```bash
ln -s ~/Enjambre\ Bit\ Dropbox/Ricardo\ Quiroga ~/Dropbox
```
