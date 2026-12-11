#!/usr/bin/env bash
# Baut ein RPM aus dem offiziellen Advanced-Renamer-.deb
# Aufruf: ./build-rpm.sh /pfad/zu/advancedrenamer_4_30_amd64.deb
set -euo pipefail
DEB="$(realpath "${1:?Pfad zur .deb angeben}")"
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/payload"
cd "$WORK"
ar x "$DEB"
tar xf data.tar.* -C payload
rpmdev-setuptree
tar czf ~/rpmbuild/SOURCES/advancedrenamer-4.30.0.tar.gz payload
rpmbuild -bb "$HERE/advancedrenamer.spec"
ls ~/rpmbuild/RPMS/x86_64/advancedrenamer-*.rpm
