# Configurar Postgres

# Agregar repositorio

    sudo sh -c 'echo "deb http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list'
    wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo apt-key add -

## instalación

    sudo apt-get update
	sudo apt-get install -y postgresql-12 postgresql-server-dev-12 postgresql-contrib-12 libpq-dev postgresql-12-hypopg

## acceder a postgres

	sudo su - postgres

## shell

	psql

### salir de la shell

	\q

### cambiar password

	ALTER USER postgres WITH PASSWORD 'postgress';

> Nota: no olvidar colocar el **;** al final

## instalar pgadmin

	sudo apt-get install pgadmin3 pgadmin4
	
## Otros

	sudo -u postgres
    createuser ricardo
	psql
	ALTER USER ricardo SUPERUSER CREATEDB;
	\q

#### pyenv
la configuración de la DB esta en el archivo `.env`

## Iniciar con el sistema

Modificar el archivo `/etc/rc0.d` o ejecutar el comando

	update-rc.d postgresql enable

## administrar servicio

	systemctrl  start|stop|restart|status postgres

## instalar soporte python

	sudo apt-get install libpq-dev python3-dev


