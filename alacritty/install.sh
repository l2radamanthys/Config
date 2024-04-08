if [ -d ~/.config/alacritty/ ]; then
    echo "Directorio ~/.config/alacritty/ ya existe"
else
    mkdir ~/.config/alacritty
fi
cp alacritty.toml ~/.config/alacritty/alacritty.toml
