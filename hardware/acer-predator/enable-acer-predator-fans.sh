#!/usr/bin/env bash
#
# enable-acer-predator-fans.sh
#
# Activa el driver NATIVO del kernel (acer_wmi / Predator v4) para controlar
# los ventiladores y la tecla Turbo en portátiles Acer Predator.
# Probado en Acer Predator PHN16-72 (board EQE_RTX) con kernel 7.0.0-43.
#
# Uso:
#   sudo ./enable-acer-predator-fans.sh            # botón cicla perfiles
#   sudo ./enable-acer-predator-fans.sh toggle     # botón alterna Turbo on/off
#   sudo ./enable-acer-predator-fans.sh --status   # solo mostrar estado
#   sudo ./enable-acer-predator-fans.sh --revert   # deshacer (restaura blacklist)
#
set -uo pipefail

MODE="cycle"
ACTION="apply"
case "${1:-}" in
  toggle)      MODE="toggle" ;;
  --status|-s) ACTION="status" ;;
  --revert|-r) ACTION="revert" ;;
  -h|--help)
    sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'
    exit 0 ;;
  "")          ;;
  *) echo "Argumento no reconocido: $1 (usa --help)" >&2; exit 1 ;;
esac

if [[ $EUID -ne 0 ]]; then
  echo "Ejecútalo con sudo: sudo $0 [toggle|--status|--revert]" >&2
  exit 1
fi

KVER="$(uname -r)"
OPTS="/etc/modprobe.d/acer_wmi.conf"
BLACKLIST="/etc/modprobe.d/blacklist-acer_wmi.conf"

show_status() {
  echo "Kernel: $KVER"
  echo "Módulo acer_wmi cargado:"; lsmod | grep -E '^acer_wmi' || echo "  (no cargado)"
  echo "Opciones ($OPTS):"; cat "$OPTS" 2>/dev/null || echo "  (no existe)"
  echo "Blacklist ($BLACKLIST):"; cat "$BLACKLIST" 2>/dev/null || echo "  (no existe)"
  echo "--- platform_profile_choices ---"; cat /sys/firmware/acpi/platform_profile_choices 2>/dev/null || echo "  (no disponible)"
  echo "--- platform_profile ---";         cat /sys/firmware/acpi/platform_profile 2>/dev/null || echo "  (no disponible)"
  echo "--- hwmon ---"; grep -H . /sys/class/hwmon/hwmon*/name 2>/dev/null || echo "  (sin hwmon)"
  echo "--- fan inputs ---"; ls /sys/class/hwmon/hwmon*/fan*_input 2>/dev/null || echo "  (sin fan*_input)"
}

revert() {
  echo "Revirtiendo: restauro blacklist y quito opciones."
  printf 'blacklist acer_wmi\n' > "$BLACKLIST"
  rm -f "$OPTS"
  modprobe -r acer_wmi 2>/dev/null || true
  echo "Hecho. Reinicia para que acer_wmi quede deshabilitado."
}

if [[ "$ACTION" == "status" ]]; then show_status; exit 0; fi
if [[ "$ACTION" == "revert" ]]; then revert; exit 0; fi

echo "=== Kernel actual: $KVER ==="
if [[ "$KVER" != 7.0.0-43-generic ]]; then
  echo "AVISO: se recomienda arrancar 7.0.0-43-generic (tiene el mejor soporte Predator v4)."
fi

# 1) Comprobar que el módulo existe y soporta predator_v4
if ! modinfo -k "$KVER" acer_wmi >/dev/null 2>&1; then
  echo "ERROR: no existe acer_wmi para el kernel $KVER." >&2
  exit 1
fi
if ! modinfo -k "$KVER" acer_wmi | grep -q 'predator_v4'; then
  echo "AVISO: el acer_wmi de $KVER no expone 'predator_v4'; podría no funcionar." >&2
fi

# 2) Quitar / comentar cualquier blacklist de acer_wmi en /etc/modprobe.d
if [[ -f "$BLACKLIST" ]]; then
  echo "Eliminando $BLACKLIST"
  rm -f "$BLACKLIST"
fi
while IFS= read -r f; do
  [[ -n "$f" ]] || continue
  if grep -qE '^[[:space:]]*blacklist[[:space:]]+acer_wmi' "$f"; then
    echo "Comentando blacklist de acer_wmi en $f"
    sed -i -E 's|^([[:space:]]*blacklist[[:space:]]+acer_wmi)|\#\1|' "$f"
  fi
done < <(grep -rIlE '^[[:space:]]*blacklist[[:space:]]+acer_wmi' /etc/modprobe.d 2>/dev/null)

# 3) Escribir opciones (persistente en cada arranque)
CYCLE=1
[[ "$MODE" == "toggle" ]] && CYCLE=0
echo "Configurando modo '$MODE' (cycle_gaming_thermal_profile=$CYCLE) en $OPTS"
cat > "$OPTS" <<EOF
# Generado por enable-acer-predator-fans.sh
# predator_v4=1 fuerza el soporte Predator v4 aunque la placa no esté en la tabla DMI.
options acer_wmi predator_v4=1 cycle_gaming_thermal_profile=$CYCLE
EOF

# 4) Limpiar el intento previo de Linuwu-Sense (DKMS / servicio)
if command -v dkms >/dev/null 2>&1 && dkms status 2>/dev/null | grep -qi '^linuwu_sense'; then
  echo "Quitando linuwu_sense de DKMS"
  dkms remove linuwu_sense/1.0 --all >/dev/null 2>&1 || \
  dkms remove -m linuwu_sense -v 1.0 --all --force >/dev/null 2>&1 || true
fi
if systemctl list-unit-files 2>/dev/null | grep -q '^linuwu_sense.service'; then
  systemctl disable --now linuwu_sense.service >/dev/null 2>&1 || true
fi

# 5) (Re)cargar el módulo
echo "Recargando acer_wmi..."
modprobe -r acer_wmi 2>/dev/null || true
if ! modprobe acer_wmi; then
  echo "ERROR al cargar acer_wmi. Revisa: dmesg | grep -i acer" >&2
  exit 1
fi

sleep 1
echo
echo "================= RESULTADO ================="
show_status
echo
echo "Prueba el botón sobre el teclado y observa:"
echo "  watch -n1 cat /sys/firmware/acpi/platform_profile"
echo "  sudo dmesg -w | grep -i acer"
echo
echo "Si el perfil no aparece, reinicia y vuelve a comprobar (el módulo"
echo "se aplica de forma limpia al arrancar con los options ya escritos)."
