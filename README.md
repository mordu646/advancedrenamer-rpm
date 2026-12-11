# Advanced Renamer – RPM-Paket für Fedora

Baut ein RPM aus dem offiziellen amd64-.deb (getestet auf Fedora 45, Version 4.30).
Enthält keine Programmdateien, die .deb muss man selbst herunterladen.

    sudo dnf install rpm-build rpmdevtools binutils
    ./build-rpm.sh /pfad/zu/advancedrenamer_4_30_amd64.deb
    sudo dnf install ~/rpmbuild/RPMS/x86_64/advancedrenamer-*.rpm

## Schnellinstallation

    ./install.sh /pfad/zu/advancedrenamer_4_30_amd64.deb

Prüfanleitung für Tester: siehe `PRUEFEN.md`.

## Deinstallation

    ./uninstall.sh

(oder nur das Paket: `sudo dnf remove advancedrenamer`)
