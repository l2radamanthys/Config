# PCManFM

Configuración del gestor de archivos ligero **PCManFM** (`default/pcmanfm.conf` y perfil histórico `LXDE/`).

## Instalación

```bash
sudo apt update
sudo apt install pcmanfm
```

## Restaurar o respaldar configuración

```bash
# Restaurar
mkdir -p ~/.config/pcmanfm/default
cp default/pcmanfm.conf ~/.config/pcmanfm/default/pcmanfm.conf

# Respaldar
cp ~/.config/pcmanfm/default/pcmanfm.conf default/pcmanfm.conf
```
