# Agregar version de Python

## Agregar el repositorio e instalar

    sudo add-apt-repository ppa:deadsnakes/ppa
    sudo apt update
    sudo apt install python3.8 python3.9

## Instalar python desde fuentes

### Pre requisitos, paquetes necesarios antes de comenzar

    sudo apt-get install build-essential checkinstall
    sudo apt-get install libreadline-dev libncursesw5-dev libssl-dev \
        libsqlite3-dev tk-dev libgdbm-dev libc6-dev libbz2-dev libffi-dev zlib1g-dev

    sudo apt-get install liblzma-dev lzma

Si no puedes instalar **libreadline-gplv2-dev** podes descargarlo desde [https://packages.ubuntu.com/focal/libreadline-gplv2-dev](este enlace) e instalar usando **dpkg -i** o reemplazar con libreadline-dev

### Descargar la version Python requerida

    cd /opt
    sudo wget https://www.python.org/ftp/python/3.9.8/Python-3.9.8.tgz

Puede ver todas las versiones disponibles desde: [https://www.python.org/downloads/](https://www.python.org/downloads/) otras versiones sugeridas para
instalar:

- 3.8.12 [https://www.python.org/ftp/python/3.8.12/Python-3.8.12.tgz](https://www.python.org/ftp/python/3.8.12/Python-3.8.12.tgz)
- 3.6.15 [https://www.python.org/ftp/python/3.6.15/Python-3.6.15.tgz](https://www.python.org/ftp/python/3.6.15/Python-3.6.15.tgz)

### Descomprimir el archivo 

    sudo tar xzf Python-3.9.8.tgz

### Configurar e instalar

    cd Python-3.9.8
    sudo ./configure --enable-optimizations
    sudo make altinstall

### Validar

Escribir en la shell

    python3.9

Deberia aparecer la version que seleccionamos.


## Agregar pip

    sudo apt-get install python3-pip

## Instalar paquetes base

    python3.9 -m pip install pipenv virtualenv

