# SSH

Guía rápida para generar, proteger y registrar claves SSH.

> **Seguridad:** Las claves privadas (`id_rsa`, `id_ed25519`, `.pem`, `.ppk`) **nunca** deben subirse a este repositorio. El archivo de configuración de hosts (`~/.ssh/config`) se documenta en [`../git/config`](../git/config).

## Generar una clave SSH moderna (Ed25519)

```bash
ssh-keygen -t ed25519 -C "tu_correo@ejemplo.com"
```

(Alternativa RSA clásica: `ssh-keygen -t rsa -b 4096 -o`)

## Permisos recomendados

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519   # o ~/.ssh/id_rsa
chmod 644 ~/.ssh/*.pub ~/.ssh/config ~/.ssh/known_hosts
```

## Registrar la clave en `ssh-agent`

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

## Copiar clave pública a un servidor remoto

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub usuario@servidor_remoto
```

O manualmente:

```bash
cat ~/.ssh/id_ed25519.pub | ssh usuario@servidor_remoto \
  "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```
