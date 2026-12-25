#!/usr/bin/env bash
# Baut ein RPM aus dem offiziellen Advanced-Renamer-.deb
# Aufruf: ./build-rpm.sh /pfad/zu/advancedrenamer_4_30_amd64.deb
set -euo pipefail
DEB="$(realpath "${1:?Pfad zur .deb angeben}")"
HERE="$(cd "$(dirname "$0")" && pwd)"

# Version aus der .deb lesen, immer dreistellig (4.30 -> 4.30.0)
VER="$(dpkg-deb -f "$DEB" Version | sed -E 's/^[0-9]+://; s/-[^-]*$//')"
[[ "$VER" =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "Fehler: unerwartete Version in der .deb: '$VER'"; exit 1; }
[[ "$VER" =~ ^[0-9]+\.[0-9]+$ ]] && VER="$VER.0"
echo "Version: $VER"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/payload"
cd "$WORK"
dpkg-deb -x "$DEB" payload
rpmdev-setuptree
tar czf ~/rpmbuild/SOURCES/"advancedrenamer-$VER.tar.gz" payload
rpmbuild -bb --define "pkgver $VER" "$HERE/advancedrenamer.spec"
ls ~/rpmbuild/RPMS/x86_64/advancedrenamer-"$VER"-*.rpm
