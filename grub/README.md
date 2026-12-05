# GRUB — Recuperación y Personalización

Guía para recuperar el gestor de arranque **GRUB** desde un Live USB y personalizarlo con **Grub Customizer** o el tema **Fallout**.

## 1. Recuperar GRUB desde Live USB (UEFI)

1. Iniciar desde un USB booteable de Ubuntu / Xubuntu.
2. Identificar las particiones correspondientes a `/`, `/home` (si está separada) y la partición `EFI`:

```bash
sudo fdisk -l
```

3. Montar las particiones (ajustar los nombres de dispositivo `/dev/sdXY` o `/dev/nvme0n1pX` según tu equipo):

```bash
sudo mount /dev/nvme0n1p2 /mnt          # partición raíz /
sudo mount /dev/nvme0n1p1 /mnt/boot/efi # partición EFI
```

4. Montar sistemas de archivos virtuales e ingresar con `chroot`:

```bash
for i in /dev /dev/pts /proc /sys /run; do sudo mount --bind "$i" "/mnt$i"; done
sudo chroot /mnt
```

5. Reinstalar y actualizar GRUB:

```bash
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=ubuntu
update-grub
exit
```

## 2. Instalar Grub Customizer

Ver también [`grub-customizer.md`](grub-customizer.md):

```bash
sudo add-apt-repository ppa:danielrichter2007/grub-customizer
sudo apt update
sudo apt install grub-customizer
```

## 3. Tema visual Fallout para GRUB

Ver también [`Install-fallout-custom-grub.md`](Install-fallout-custom-grub.md) (vista previa en `fallout-pipboy.gif`):

```bash
wget -O - https://github.com/shvchk/fallout-grub-theme/raw/master/install.sh | bash
```
