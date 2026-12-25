#!/usr/bin/env bash
# Installiert oder aktualisiert Advanced Renamer: offizielle .deb laden, lokal RPM bauen, per dnf installieren.
# Aufruf: ./update.sh [--force | --check]
#   --check  prüft nur und gibt "<status> <installiert> <neueste>" aus
#            (Status: missing, update, current)
set -euo pipefail

SITE="https://www.advancedrenamer.com"
HERE="$(cd "$(dirname "$0")" && pwd)"
DL="${XDG_CACHE_HOME:-$HOME/.cache}/advancedrenamer-rpm"
MODE="${1:-}"
case "$MODE" in ""|--force|--check) ;; *) echo "Aufruf: $0 [--force | --check]" >&2; exit 2 ;; esac

die() { echo "Fehler: $*" >&2; exit 1; }
# 4.30 -> 4.30.0, damit Dateiname, .deb und RPM vergleichbar sind
norm() { if [[ "$1" =~ ^[0-9]+\.[0-9]+$ ]]; then echo "$1.0"; else echo "$1"; fi; }

[[ "$(uname -m)" == "x86_64" ]] || die "nur x86_64 wird unterstützt."
command -v dnf >/dev/null || die "dnf nicht gefunden (kein Fedora?)."

# Neueste Version von der Download-Seite des Herstellers lesen
PAGE="$(curl -fsSL --proto '=https' --max-time 30 "$SITE/download")" \
    || die "Download-Seite nicht erreichbar: $SITE/download"
FILE="$(grep -oE 'advancedrenamer_[0-9]+(_[0-9]+)+_amd64\.deb' <<<"$PAGE" | sort -Vu | tail -n 1 || true)"
[[ -n "$FILE" ]] || die "keine .deb auf der Download-Seite gefunden. Seite geändert? $SITE/download"
LATEST="$(sed -E 's/^advancedrenamer_(.*)_amd64\.deb$/\1/; s/_/./g' <<<"$FILE")"
LATEST="$(norm "$LATEST")"
INST="$(rpm -q --qf '%{VERSION}' advancedrenamer 2>/dev/null)" || INST=""

if [[ -z "$INST" ]]; then STATE=missing
elif [[ "$INST" != "$LATEST" && "$(printf '%s\n' "$INST" "$LATEST" | sort -V | tail -n 1)" == "$LATEST" ]]; then STATE=update
else STATE=current; fi

if [[ "$MODE" == "--check" ]]; then echo "$STATE ${INST:--} $LATEST"; exit 0; fi

echo "Installiert: ${INST:-nichts}   Neueste: $LATEST"
if [[ $STATE == current && "$MODE" != "--force" ]]; then echo "Bereits aktuell."; exit 0; fi

# Werkzeuge
need=()
command -v dpkg-deb >/dev/null || need+=(dpkg)
command -v rpmbuild >/dev/null || need+=(rpm-build)
command -v rpmdev-setuptree >/dev/null || need+=(rpmdevtools)
if (( ${#need[@]} )); then sudo dnf install -y "${need[@]}"; fi

# Download. Der Hersteller nennt keine Prüfsumme, daher Inhalt der .deb prüfen.
mkdir -p "$DL"
DEB="$DL/$FILE"
if [[ ! -f "$DEB" ]]; then
    curl -fL --proto '=https' -o "$DEB.part" "$SITE/down/linux/$FILE"
    PKG="$(dpkg-deb -f "$DEB.part" Package 2>/dev/null || true)"
    if [[ "$PKG" != advancedrenamer ]] || ! dpkg-deb --contents "$DEB.part" >/dev/null; then
        rm -f "$DEB.part"
        die "die geladene Datei ist kein gültiges Advanced-Renamer-Paket."
    fi
    mv -f "$DEB.part" "$DEB"
fi
VER="$(norm "$(dpkg-deb -f "$DEB" Version | sed -E 's/^[0-9]+://; s/-[^-]*$//')")"
[[ "$VER" == "$LATEST" ]] || die "die .deb enthält Version $VER, erwartet war $LATEST."

# Bauen (erst danach wird die alte Version angefasst)
"$HERE/build-rpm.sh" "$DEB"
RPM="$(ls -1t "$HOME"/rpmbuild/RPMS/x86_64/advancedrenamer-"$LATEST"-*.rpm | head -n 1)"
if [[ "$INST" == "$LATEST" ]]; then
    sudo dnf reinstall -y "$RPM"
else
    sudo dnf install -y "$RPM"
fi

# Aufräumen, nur die neueste Version behalten
find "$HOME/rpmbuild/RPMS/x86_64" -name 'advancedrenamer-*.rpm' ! -name "$(basename "$RPM")" -delete
find "$HOME/rpmbuild/SOURCES" -name 'advancedrenamer-*.tar.gz' -delete
find "$DL" -name 'advancedrenamer_*.deb' ! -name "$FILE" -delete

echo "Fertig: $(rpm -q advancedrenamer)"
