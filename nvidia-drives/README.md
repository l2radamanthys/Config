# Drivers NVIDIA y CUDA

Guía de instalación y verificación de controladores propietarios **NVIDIA** en Ubuntu 24.04 LTS.

> **Hardware actual del equipo:** `NVIDIA GeForce RTX 4060 Laptop GPU` — driver activo serie `595` (`595.112.07`).

## 1. Detectar la tarjeta gráfica

```bash
lspci | grep -iE 'vga|3d|nvidia'
```

## 2. Agregar el PPA oficial de Graphics Drivers

```bash
sudo add-apt-repository ppa:graphics-drivers/ppa -y
sudo apt update
```

## 3. Listar drivers recomendados e instalar

```bash
ubuntu-drivers devices
```

Instalar automáticamente la versión recomendada o especificar la rama deseada:

```bash
# Instalación recomendada automática
sudo ubuntu-drivers install

# O versión específica (ajustar el número de rama según `ubuntu-drivers devices`)
sudo apt install nvidia-driver-595-open nvidia-utils-595
```

Reiniciar el sistema y verificar con:

```bash
nvidia-smi
```

## 4. Soporte CUDA (Ubuntu 24.04)

Instalar el keyring oficial de NVIDIA CUDA (sin `apt-key`):

```bash
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
rm -f cuda-keyring_1.1-1_all.deb
sudo apt update
sudo apt install cuda-toolkit
```
