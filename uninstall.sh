#!/usr/bin/env bash
# Entfernt Advanced Renamer (RPM) und optional Build-Reste und Einstellungen
set -euo pipefail

# 1. Paket entfernen
if rpm -q advancedrenamer >/dev/null 2>&1; then
  sudo dnf remove -y advancedrenamer
else
  echo ">> Paket advancedrenamer ist nicht installiert."
fi

# 2. Build-Reste in ~/rpmbuild
read -rp "Build-Reste in ~/rpmbuild löschen? [j/N] " a
if [[ "$a" =~ ^[jJyY]$ ]]; then
  rm -f ~/rpmbuild/RPMS/x86_64/advancedrenamer-*.rpm \
        ~/rpmbuild/SOURCES/advancedrenamer-*.tar.gz
  echo ">> Build-Reste gelöscht."
fi

# 3. Benutzereinstellungen (nur anzeigen und nachfragen)
mapfile -t CFG < <(find ~/.config ~/.local/share ~/.cache -maxdepth 1 -iname '*advancedrenamer*' 2>/dev/null)
if (( ${#CFG[@]} )); then
  echo ">> Gefundene Einstellungen/Daten:"; printf '   %s\n' "${CFG[@]}"
  read -rp "Diese auch löschen? [j/N] " a
  [[ "$a" =~ ^[jJyY]$ ]] && rm -rf "${CFG[@]}" && echo ">> Gelöscht."
fi

echo ">> Fertig."
