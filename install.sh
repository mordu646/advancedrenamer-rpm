#!/usr/bin/env bash
# Baut und installiert Advanced Renamer als RPM auf Fedora
# Aufruf: ./install.sh [/pfad/zu/advancedrenamer_4_30_amd64.deb]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

# 1. System prüfen
[[ "$(uname -m)" == "x86_64" ]] || { echo "Fehler: nur x86_64 wird unterstützt."; exit 1; }
command -v dnf >/dev/null || { echo "Fehler: dnf nicht gefunden (kein Fedora?)."; exit 1; }

# 2. .deb finden (Argument oder ~/Downloads)
DEB="${1:-}"
if [[ -z "$DEB" ]]; then
  DEB="$(ls -t ~/Downloads/advancedrenamer_*_amd64.deb 2>/dev/null | head -n1 || true)"
fi
[[ -f "$DEB" ]] || { echo "Fehler: .deb nicht gefunden. Aufruf: ./install.sh /pfad/zur/datei.deb"; exit 1; }
echo ">> Verwende: $DEB"

# 3. Build-Werkzeuge installieren
sudo dnf install -y rpm-build rpmdevtools binutils

# 4. RPM bauen
"$HERE/build-rpm.sh" "$DEB"

# 5. Neueste RPM installieren
RPM="$(ls -t ~/rpmbuild/RPMS/x86_64/advancedrenamer-*.rpm | head -n1)"
echo ">> Installiere: $RPM"
sudo dnf install -y "$RPM"

echo ">> Fertig. Prüfen mit: rpm -q advancedrenamer"
