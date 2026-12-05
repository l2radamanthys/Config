#!/usr/bin/env bash
set -euo pipefail

# Rutas principales
ARCHIVE="$HOME/Descargas/Antigravity IDE.tar.gz"
INSTALL_DIR="/opt/antigravity"
BIN_LINK="/usr/local/bin/antigravity"
DESKTOP_FILE="/usr/share/applications/antigravity.desktop"
TMP_DIR=$(mktemp -d)

# Limpieza automática de carpeta temporal al salir
trap 'rm -rf "$TMP_DIR"' EXIT

# 1. Verificar que el archivo descargado exista
if [[ ! -f "$ARCHIVE" ]]; then
    echo "❌ Error: No se encontró el archivo '$ARCHIVE'."
    exit 1
fi

echo "📦 Extrayendo '$ARCHIVE'..."
tar -xzf "$ARCHIVE" -C "$TMP_DIR"

# Detectar si el comprimido tiene una única carpeta raíz o los archivos sueltos
ITEMS=("$TMP_DIR"/*)
if [[ ${#ITEMS[@]} -eq 1 && -d "${ITEMS[0]}" ]]; then
    SOURCE_DIR="${ITEMS[0]}"
else
    SOURCE_DIR="$TMP_DIR"
fi

# 2. Cerrar instancias en ejecución de Antigravity IDE
echo "🛑 Cerrando instancias activas de Antigravity IDE..."
pkill -f "$INSTALL_DIR" 2>/dev/null || true
sleep 1

# 3. Reemplazar instalación anterior (requiere sudo)
echo "🧹 Limpiando instalación previa en $INSTALL_DIR..."
sudo rm -rf "$INSTALL_DIR"
sudo mkdir -p "$INSTALL_DIR"

echo "📂 Instalando archivos nuevos..."
sudo cp -a "$SOURCE_DIR"/. "$INSTALL_DIR"/
sudo chown -R root:root "$INSTALL_DIR"

# 4. Configurar permisos de chrome-sandbox (evita error SUID en Ubuntu 24.04)
if [[ -f "$INSTALL_DIR/chrome-sandbox" ]]; then
    echo "🔒 Configurando permisos de chrome-sandbox..."
    sudo chown root:root "$INSTALL_DIR/chrome-sandbox"
    sudo chmod 4755 "$INSTALL_DIR/chrome-sandbox"
fi

# 5. Detectar el ejecutable principal y actualizar enlace simbólico
EXEC_BIN=""
for candidate in "antigravity" "antigravity-ide" "Antigravity" "Antigravity IDE"; do
    if [[ -f "$INSTALL_DIR/$candidate" ]]; then
        EXEC_BIN="$INSTALL_DIR/$candidate"
        sudo chmod +x "$EXEC_BIN"
        break
    fi
done

if [[ -n "$EXEC_BIN" ]]; then
    echo "🔗 Actualizando enlace simbólico en $BIN_LINK..."
    sudo ln -sf "$EXEC_BIN" "$BIN_LINK"
else
    echo "⚠️ Aviso: No se detectó automáticamente el binario principal en $INSTALL_DIR. Revisa el nombre del ejecutable."
fi

# 6. Crear o actualizar acceso directo del menú de aplicaciones (XFCE / escritorio)
if [[ -n "$EXEC_BIN" ]]; then
    ICON_PATH=$(find "$INSTALL_DIR" -maxdepth 3 -type f \( -name "*.png" -o -name "*.svg" \) | head -n 1 || true)
    echo "🖥️ Actualizando entrada de escritorio en $DESKTOP_FILE..."
    sudo tee "$DESKTOP_FILE" > /dev/null <<EOF
[Desktop Entry]
Name=Antigravity IDE
Comment=AI-powered Integrated Development Environment
Exec="$EXEC_BIN" %F
Icon=${ICON_PATH:-antigravity}
Terminal=false
Type=Application
Categories=Development;IDE;
StartupNotify=true
EOF
fi

echo "✅ Antigravity IDE se ha instalado/actualizado correctamente en $INSTALL_DIR."
