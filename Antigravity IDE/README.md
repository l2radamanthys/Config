# Antigravity IDE - Instalacion

Descargar Antigravity IDE desde https://antigravity.google/download#antigravity-ide

Descomprimir

```
cd ~/Downloads
tar -xvzf "Antigravity IDE.tar.gz"
```

Mover binarios y corregir permisos

```
sudo mv "Antigravity IDE" /opt/antigravity
sudo chown root:root /opt/antigravity/chrome-sandbox
sudo chmod 4755 /opt/antigravity/chrome-sandbox
```

Crear un acceso directo para Escritorio

```
cat << 'EOF' > ~/.local/share/applications/antigravity-ide.desktop
[Desktop Entry]
Name=Antigravity IDE
Exec=/opt/antigravity/antigravity-ide %U
Icon=/opt/antigravity/resources/app/resources/linux/code.png
Type=Application
Categories=Development;IDE;
EOF
```

Refrescar el escritorio para ver los cambios.