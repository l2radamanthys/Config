# Acer Predator — Control de Ventiladores y Perfiles Térmicos

Script y documentación para activar el soporte nativo del módulo `acer_wmi` (**Predator v4**) en Linux, permitiendo controlar los ventiladores, perfiles térmicos (`platform_profile`) y el botón físico **Turbo / Mode** en portátiles **Acer Predator** (probado en **Acer Predator PHN16-72 / board `EQE_RTX`**).

## Archivo incluido

- `enable-acer-predator-fans.sh`: configura `/etc/modprobe.d/acer_wmi.conf` (`predator_v4=1`), elimina bloqueos previos (`blacklist-acer_wmi.conf`), limpia restos de `linuwu_sense` en DKMS/systemd si existen y recarga `acer_wmi`.

## Uso

```bash
# Modo por defecto: el botón cicla perfiles térmicos (quiet -> balanced -> performance -> turbo)
sudo ./enable-acer-predator-fans.sh

# Modo toggle: el botón alterna Turbo on/off
sudo ./enable-acer-predator-fans.sh toggle

# Consultar estado actual (módulo, perfiles disponibles, sensores hwmon y RPM)
sudo ./enable-acer-predator-fans.sh --status

# Revertir cambios y restaurar blacklist
sudo ./enable-acer-predator-fans.sh --revert
```

## Verificación en tiempo real

```bash
# Observar cambios de perfil térmico al pulsar el botón
watch -n1 cat /sys/firmware/acpi/platform_profile

# Ver eventos del driver en el kernel
sudo dmesg -w | grep -i acer
```
