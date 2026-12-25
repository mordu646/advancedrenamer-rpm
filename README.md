# Advanced Renamer – RPM-Paket für Fedora

Baut aus dem offiziellen amd64-`.deb` von Advanced Renamer ein RPM für Fedora (DNF).
Für die private, nicht-kommerzielle Nutzung. Es gelten die Lizenzbedingungen des Herstellers.

**Dieses Repo enthält keine Programmdateien.** Die `.deb` kommt immer direkt vom Hersteller:
https://www.advancedrenamer.com/

Getestet mit Fedora 45 (x86_64) und Advanced Renamer 4.30.

## AR Manager

![AR Manager](docs/screenshot.png)

Der **AR Manager** ist eine kleine GTK4-App zum Installieren, Aktualisieren und Entfernen:

1. Prüft auf der Download-Seite des Herstellers, welche Version die neueste ist
2. Lädt die offizielle `.deb` direkt vom Hersteller
3. Baut daraus auf deinem Rechner ein RPM und installiert es per `dnf`
4. Räumt alte `.deb`- und `.rpm`-Dateien auf

### Installation über COPR (Fedora)

    sudo dnf copr enable mordu/ar-manager
    sudo dnf install ar-manager

Danach im App-Menü „AR Manager“ starten. Das COPR-Paket enthält nur den Manager, Advanced Renamer wird direkt vom Hersteller geladen.
Projekt: https://copr.fedorainfracloud.org/coprs/mordu/ar-manager/

### Ohne Installation

Direkt aus dem Repo starten:

    sudo dnf install python3-gobject gtk4 libadwaita
    ./ar-manager.sh

Im Terminal geht es auch ohne Fenster:

| Befehl | Wirkung |
|---|---|
| `./update.sh` | installiert oder aktualisiert |
| `./update.sh --check` | prüft nur, ändert nichts |
| `./update.sh --force` | baut und installiert die neueste Version erneut |

## Dateien

| Datei | Zweck |
|---|---|
| `advancedrenamer.spec` | RPM-Bauanleitung |
| `ar-manager.py`, `ar-manager.sh` | der AR Manager |
| `update.sh` | sucht die neueste Version, lädt, baut und installiert sie |
| `packaging/` | RPM-Paket, Menüeintrag und Icon für den AR Manager |
| `build-rpm.sh` | entpackt die .deb und baut das RPM |
| `install.sh` | installiert die Build-Tools, baut und installiert das RPM |
| `uninstall.sh` | entfernt das Paket, optional Build-Reste und Einstellungen |
| `PRUEFEN.md` | Checkliste zum Testen |

## Installation mit selbst geladener .deb

    ./install.sh /pfad/zu/advancedrenamer_4_30_amd64.deb

Danach im App-Menü „Advanced Renamer“ starten oder im Terminal `advancedrenamer` eingeben.

## Deinstallation

    ./uninstall.sh

Oder nur das Paket entfernen: `sudo dnf remove advancedrenamer`

## Hinweise

- Updates kommen nicht von allein. Der AR Manager prüft beim Start und mit „Nach Updates suchen“, installiert wird erst auf Klick.
- Der Hersteller nennt auf der Download-Seite keine Prüfsumme. Geprüft wird die HTTPS-Verbindung und ob die Datei ein gültiges Advanced-Renamer-Paket der erwarteten Version ist.
- Nur x86_64.

## Lizenz und rechtliche Hinweise

- **Inoffizielles Projekt.** Kein Teil von Advanced Renamer und nicht vom Hersteller unterstützt.
- Advanced Renamer ist Copyright (c) Kim Jensen / Hulubulu Software. Es gelten die Lizenzbedingungen: https://www.advancedrenamer.com/license
- Dieses Repo enthält nur Build-Skripte. **Jeder baut das RPM selbst aus seiner eigenen, offiziellen .deb, nur für das eigene System.** Fertige RPM-Pakete werden hier nicht verteilt und sollen nicht weitergegeben werden.
- Das RPM enthält alle Dateien der .deb unverändert, einschließlich der Lizenzdatei.
- Kostenlos nur für gelegentliche private Nutzung. Bei häufiger Nutzung ist eine persönliche Lizenz nötig. Unternehmen, Behörden und gemeinnützige Organisationen brauchen eine kommerzielle Lizenz.
- Datenschutz (z. B. Update-Check): https://www.advancedrenamer.com/privacy
- Die Skripte in diesem Repo stehen unter der [MIT-Lizenz](LICENSE), ohne Gewähr. Für Advanced Renamer selbst gilt sie nicht.
