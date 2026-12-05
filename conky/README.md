# Conky

Monitor de sistema de escritorio transparente para XFCE4 con métricas de CPU, temperatura, memoria RAM, GPU NVIDIA, discos, red y batería.

## Perfiles incluidos

| Archivo | Equipo / Uso | Detalles principales |
| :--- | :--- | :--- |
| `conkyrc_predator` | **Equipo actual (Acer Predator i9 + RTX 4060)** | Diseño compacto (`240px`), ventana transparente ARGB, 24 hilos de CPU en grilla (`01-24`), temperatura CPU vía `lm-sensors`, uso/temperatura/VRAM de GPU vía `nvidia-smi`, discos `/` y `/home`, tráfico en `wlp0s20f3` y batería `BAT1`. |
| `conkyrc_notebook` | Notebook anterior | Perfil histórico de notebook. |
| `conkyrc_pc` | PC de escritorio | Perfil histórico para PC sin batería. |

## Instalación en Ubuntu 24.04

### 1. Instalar Conky y sensores

```bash
sudo apt update
sudo apt install conky-all lm-sensors
```

Detectar sensores de temperatura del hardware:

```bash
sudo sensors-detect
```

### 2. Soporte para GPU NVIDIA

El perfil `conkyrc_predator` usa `nvidia-smi` (incluido con el paquete `nvidia-utils-*` del driver instalado, por ejemplo `nvidia-utils-595`).

### 3. Conky Manager 2 (opcional)

```bash
sudo add-apt-repository ppa:ubuntuhandbook1/conkymanager2
sudo apt update
sudo apt install conky-manager2
```

## Restaurar o respaldar configuración

```bash
# Instalar el perfil actual del equipo
make install-predator

# O bien otros perfiles
make install-notebook
make install-pc

# Respaldar cambios actuales de ~/.conkyrc al repositorio
make backup
```

## Inicio automático con XFCE

Crear el script de arranque retrasado `/usr/local/bin/conky-start` (para evitar solapamiento al cargar el compositor de XFCE):

```bash
sudo tee /usr/local/bin/conky-start > /dev/null <<'EOF'
#!/usr/bin/env bash
sleep 10 && conky &
EOF
sudo chmod +x /usr/local/bin/conky-start
```

Luego añadir `/usr/local/bin/conky-start` en **Sesión e inicio → Autoarranque de aplicaciones** en XFCE.
