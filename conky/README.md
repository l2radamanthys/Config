# Conky

## Agregar repositorio

    sudo add-apt-repository ppa:tomtomtom/conky-manager

Instalar conky-manager

    sudo apt install conky-manager2

## Instalar conky

	sudo apt-get install conky-all lm-sensors


## Agregar soporte nvidia

    sudo apt-get install nvidia-utils-525


## Detectar sensores

	sudo sensors-detect

## crear script de inicio

	sudo vim /usr/bin/conky-start

### Agregar el siguiente contenido

	#!/bin/bash
	sleep 10 && conky;

### Dar permiso de ejecucion

	sudo chmod a+x /usr/bin/conky-start

### Copiar el archivo correspondiente a la HOME y renombrar como `.conkyrc`

	cd Workspace/Config/conky
    cp conkyrc_notebook ~/.conkyrc

