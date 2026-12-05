# AutoKey

Configuración de frases y atajos de teclado para [AutoKey](https://github.com/autokey/autokey) en X11/XFCE (especialmente útil para teclados sin tecla física `<` / `>`).

## Frases personalizadas incluidas (`My Phrases/`)

| Frase | Texto insertado | Atajo configurado | Archivos |
| :--- | :--- | :--- | :--- |
| `lt` | `<` | `Super + ,` | `My Phrases/lt.txt`, `My Phrases/.lt.json` |
| `gt` | `>` | `Super + .` | `My Phrases/gt.txt`, `My Phrases/.gt.json` |

## Instalación en Ubuntu

```bash
sudo apt update
sudo apt install autokey-gtk   # o autokey-qt
```

## Restaurar o respaldar frases

```bash
# Restaurar frases personalizadas
mkdir -p ~/.config/autokey/data/"My Phrases"
cp "My Phrases"/lt.txt "My Phrases"/.lt.json \
   "My Phrases"/gt.txt "My Phrases"/.gt.json \
   ~/.config/autokey/data/"My Phrases"/

# Respaldar frases actuales
cp ~/.config/autokey/data/"My Phrases"/lt.txt \
   ~/.config/autokey/data/"My Phrases"/.lt.json \
   ~/.config/autokey/data/"My Phrases"/gt.txt \
   ~/.config/autokey/data/"My Phrases"/.gt.json \
   "My Phrases"/
```

> **Nota:** Reinicia AutoKey después de restaurar los archivos para que recargue los atajos.
