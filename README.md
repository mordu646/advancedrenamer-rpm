# Advanced Renamer – RPM-Paket für Fedora

Baut aus dem offiziellen amd64-`.deb` von Advanced Renamer ein RPM für Fedora (DNF).
Für die private, nicht-kommerzielle Nutzung. Es gelten die Lizenzbedingungen des Herstellers.

**Dieses Repo enthält keine Programmdateien.** Die `.deb` lädst du selbst herunter:
https://www.advancedrenamer.com/

Getestet mit Fedora 45 (x86_64) und Advanced Renamer 4.30.

## Dateien

| Datei | Zweck |
|---|---|
| `advancedrenamer.spec` | RPM-Bauanleitung |
| `build-rpm.sh` | entpackt die .deb und baut das RPM |
| `install.sh` | installiert die Build-Tools, baut und installiert das RPM |
| `uninstall.sh` | entfernt das Paket, optional Build-Reste und Einstellungen |
| `PRUEFEN.md` | Checkliste zum Testen |

## Installation

    ./install.sh /pfad/zu/advancedrenamer_4_30_amd64.deb

Danach im App-Menü „Advanced Renamer“ starten oder im Terminal `advancedrenamer` eingeben.

## Deinstallation

    ./uninstall.sh

Oder nur das Paket entfernen: `sudo dnf remove advancedrenamer`

## Hinweise

- Das Paket bekommt keine automatischen Updates. Bei einer neuen Version: neue .deb laden, `Version` in der Spec anpassen und neu bauen.
- Nur x86_64.
