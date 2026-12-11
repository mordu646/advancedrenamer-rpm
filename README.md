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

## Lizenz und rechtliche Hinweise

- **Inoffizielles Projekt.** Kein Teil von Advanced Renamer und nicht vom Hersteller unterstützt.
- Advanced Renamer ist Copyright (c) Kim Jensen / Hulubulu Software. Es gelten die Lizenzbedingungen: https://www.advancedrenamer.com/license
- Dieses Repo enthält nur Build-Skripte. **Jeder baut das RPM selbst aus seiner eigenen, offiziellen .deb, nur für das eigene System.** Fertige RPM-Pakete werden hier nicht verteilt und sollen nicht weitergegeben werden.
- Das RPM enthält alle Dateien der .deb unverändert, einschließlich der Lizenzdatei.
- Kostenlos nur für gelegentliche private Nutzung. Bei häufiger Nutzung ist eine persönliche Lizenz nötig. Unternehmen, Behörden und gemeinnützige Organisationen brauchen eine kommerzielle Lizenz.
- Datenschutz (z. B. Update-Check): https://www.advancedrenamer.com/privacy
- Die Skripte in diesem Repo werden ohne Gewähr bereitgestellt.
