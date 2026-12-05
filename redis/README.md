# Redis

Instalación y gestión del servicio **Redis** en Ubuntu.

## Instalación

```bash
sudo apt update
sudo apt install redis-server
```

## Gestionar el servicio

```bash
sudo systemctl enable --now redis-server
sudo systemctl status redis-server
```

Verificación rápida:

```bash
redis-cli ping   # debe responder PONG
```
