# Insomnia

Instalación del cliente REST/GraphQL **Insomnia** en Ubuntu.

## Instalación vía APT (Kong)

```bash
curl -1sLf 'https://packages.konghq.com/public/insomnia/setup.deb.sh' | sudo -E distro=ubuntu codename=focal bash
sudo apt update
sudo apt install insomnia
```

> Alternativamente se puede descargar el paquete `.deb` oficial desde <https://insomnia.rest/download>.
