#!/bin/bash
# For computers installed from an SL Photon Linux stick made before 2026-12-24: brings SL Photon Update, once. Run with sudo.
# Para equipos instalados antes del 24 de diciembre de 2026: agrega SL Photon Update, una sola vez. Con sudo.
set -euo pipefail
KEY=5301CF6FD6EEEE665E9F4526F37A4D23A41E150C
URL=https://github.com/javsev3-commits/sl-photon/releases/download/stable
C=/etc/pacman.conf
t() { [[ ${LANG:-} == es* || $(sed -n 's/^LANG=//p' /etc/locale.conf 2>/dev/null) == es* ]] && echo "$2" || echo "$1"; }
die() { echo "STOPPED: $*" >&2; exit 1; }
main() {
  [[ $EUID == 0 ]] || die "$(t "Run it with sudo." "Ejecútalo con sudo.")"
  grep -q 'SL Photon\|STPhoton' /etc/os-release && grep -q '^\[w-eras\]' "$C" || die "$(t "This is not SL Photon Linux." "Esto no es SL Photon Linux.")"
  if pacman -Q photon-update >/dev/null 2>&1; then t "SL Photon Update is here already. Nothing to do." "SL Photon Update ya está instalado. No hay nada que hacer."; exit 0; fi
  w=$(mktemp -d); trap 'rm -rf "${w:?}"' EXIT
  curl -sfL --retry 3 -o "$w/key" "$URL/w-eras.gpg" || die "$(t "No internet connection." "No hay conexión a internet.")"
  # Exactly our key and nothing else in the file
  [[ $(gpg --homedir "$w" --show-keys --with-colons "$w/key" 2>/dev/null | awk -F: '/^pub/{p=1;next} /^fpr/&&p{print $10;p=0}') == "$KEY" ]] || die "$(t "The signature key is not the expected one." "La clave de firma no es la esperada.")"
  pacman-key --add "$w/key" >/dev/null 2>&1; pacman-key --lsign-key "$KEY" >/dev/null 2>&1
  awk -v u="$URL" '/^\[/{skip=($0=="[w-eras]"||$0=="[omarchy]")} /^\[core\]/{print "[w-eras]\nSigLevel = Required\nServer = " u "\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch"} !skip' "$C" > "$w/conf"
  # First without changing anything: does the newest desktop fit the Windows modes?
  mkdir -p "$w/db"; ln -s /var/lib/pacman/local "$w/db/local"; chmod 755 "$w" "$w/db"
  pacman --config "$w/conf" --dbpath "$w/db" --disable-sandbox -Sy >/dev/null
  pacman --config "$w/conf" --dbpath "$w/db" -Su --needed --print sl-photon >/dev/null 2>"$w/why" || { cat "$w/why" >&2; die "$(t "The system has to wait for a later version. Nothing was changed." "El sistema debe esperar una versión posterior. No se cambió nada.")"; }
  [[ -e $C.before-photon-update ]] || cp "$C" "$C.before-photon-update"
  cat "$w/conf" > "$C"
  # The Omarchy mode reads the keyboard from here
  k=$(sed -n 's/.*"XkbLayout" "\([a-z-]*\)".*/\1/p' /etc/X11/xorg.conf.d/00-keyboard.conf 2>/dev/null); grep -q '^XKBLAYOUT=' /etc/vconsole.conf || [[ -z $k ]] || echo "XKBLAYOUT=$k" >> /etc/vconsole.conf
  t "Bringing the system up to date and adding SL Photon Update..." "Actualizando el sistema y agregando SL Photon Update..."
  pacman -Sy --noconfirm --needed archlinux-keyring omarchy-keyring
  pacman -Su --noconfirm --needed photon-update
  echo; t "Done. Restart, then open SL Photon Update: it brings the rest." "Listo. Reinicia y abre SL Photon Update: trae lo demás."
}
main "$@"
