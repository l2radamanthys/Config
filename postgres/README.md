# PostgreSQL

Guía de instalación y administración básica de **PostgreSQL** en Ubuntu 24.04 LTS utilizando el repositorio oficial **PGDG**.

## 1. Añadir repositorio oficial PGDG (sin `apt-key`)

```bash
sudo apt install curl ca-certificates
sudo install -d /usr/share/postgresql-common/pgdg
sudo curl -o /usr/share/postgresql-common/pgdg/apt.postgresql.org.asc --fail \
  https://www.postgresql.org/media/keys/ACCC4CF8.asc

echo "deb [signed-by=/usr/share/postgresql-common/pgdg/apt.postgresql.org.asc] https://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" | \
  sudo tee /etc/apt/sources.list.d/pgdg.list > /dev/null

sudo apt update
```

## 2. Instalación

```bash
# Instalar PostgreSQL (versión actual por defecto, p. ej. 16/17) y librerías de desarrollo
sudo apt install -y postgresql postgresql-contrib libpq-dev python3-dev
```

## 3. Administración de usuarios y acceso

### Acceder a la consola `psql`

```bash
sudo -u postgres psql
```

Salir de `psql`: `\q`

### Cambiar contraseña del usuario `postgres`

```sql
ALTER USER postgres WITH PASSWORD 'tu_password_seguro';
```

> No olvidar el punto y coma (`;`) al final de cada sentencia SQL.

### Crear superusuario local

```bash
sudo -u postgres createuser --superuser "$USER"
```

## 4. Gestionar el servicio con `systemctl`

```bash
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
sudo systemctl restart postgresql
```
