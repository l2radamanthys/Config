# MongoDB

Guía de instalación de **MongoDB Community Edition** en Ubuntu 24.04 LTS (Noble Numbat).

## 1. Importar clave pública y agregar repositorio (MongoDB 8.0)

```bash
sudo apt install gnupg curl
curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | \
  sudo gpg -o /usr/share/keyrings/mongodb-server-8.0.gpg --dearmor

echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.0 multiverse" | \
  sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list > /dev/null

sudo apt update
```

## 2. Instalar MongoDB

```bash
sudo apt install -y mongodb-org
```

## 3. Gestionar el servicio

```bash
sudo systemctl enable --now mongod
sudo systemctl status mongod
```

- **Archivo de configuración**: `/etc/mongod.conf`
- **Conexión local**:

```bash
mongosh --host 127.0.0.1:27017
```
