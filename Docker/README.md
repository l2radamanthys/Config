# Docker

Guía de instalación y configuración de **Docker Engine** y **Docker Compose v2** en Ubuntu 24.04 LTS (Noble Numbat) usando el repositorio oficial con clave GPG en `/etc/apt/keyrings` (sin `apt-key`, que está deprecado).

## 1. Añadir el repositorio oficial de Docker

```bash
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
```

## 2. Instalar Docker Engine y plugins (Compose y Buildx)

```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
```

Verificar la instalación:

```bash
docker --version
docker compose version
sudo systemctl status docker
```

## 3. Usar Docker sin `sudo`

```bash
sudo groupadd -f docker
sudo usermod -aG docker "$USER"
newgrp docker
```

Prueba rápida:

```bash
docker run --rm hello-world
```
