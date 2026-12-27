<p align="center">
  <img src="packaging/ar-manager.svg" width="96" alt="Icon des AR Managers">
</p>

# AR Manager für Fedora

Der **AR Manager** installiert, aktualisiert und entfernt **Advanced Renamer** unter Fedora. Er lädt das offizielle `.deb` direkt vom Hersteller, baut daraus auf deinem Rechner ein RPM und installiert es mit DNF.

🇬🇧 [English version](README.md) · 📖 [Wiki](https://wiki.mordulab.bid) · 📦 [COPR](https://copr.fedorainfracloud.org/coprs/mordu/ar-manager/)

[![Geschrieben in: Python + Shell](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/python-shell-de.svg)](https://github.com/mordu646/advancedrenamer-rpm)
[![Lizenz: MIT](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/mit-de.svg)](LICENSE)
[![Buy Me a Coffee: mordu](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/buy-me-a-coffee.svg)](https://buymeacoffee.com/mordu)

> **Inoffizielles Community-Projekt**, nicht vom Hersteller und nicht von ihm unterstützt. Advanced Renamer ist © Kim Jensen / Hulubulu Software.
> Repo und COPR-Paket enthalten nur den Manager und die Build-Skripte, nicht Advanced Renamer selbst.

<p align="center">
  <img src="docs/screenshot.png" width="490" alt="AR Manager mit installierter und neuester Version">
</p>

## Installation

Für Fedora 43, 44, 45 und Rawhide (x86_64):

```bash
sudo dnf copr enable mordu/ar-manager
sudo dnf install ar-manager
```

Öffne danach **AR Manager** im App-Menü und klicke auf **Installieren**. Es öffnet sich ein Terminal, das dich nach deinem Passwort fragt, sobald DNF es braucht. Anschließend findest du **Advanced Renamer** im App-Menü oder startest es mit `advancedrenamer`.

Getestet mit Fedora 45 und Advanced Renamer 4.30.

## Benutzung

Das Fenster zeigt, welche Version installiert ist, welche der Hersteller gerade anbietet und ob du aktuell bist. Geprüft wird beim Start und mit <kbd>F5</kbd>.

| Schaltfläche | Was passiert |
|---|---|
| **Installieren** / **Aktualisieren** | Holt die neueste Version, falls du sie noch nicht hast |
| **Neu installieren** | Baut und installiert die neueste Version noch einmal, z. B. wenn etwas klemmt |
| **Deinstallieren** | Entfernt Advanced Renamer und fragt einzeln nach Build-Resten und Einstellungen |

### Updates

- **Advanced Renamer** aktualisierst du im AR Manager. Das passiert nicht automatisch und auch nicht über `dnf upgrade`.
- **Der AR Manager** selbst kommt mit den normalen Systemupdates (`sudo dnf upgrade`).

### Im Terminal

```bash
/usr/share/ar-manager/update.sh           # installieren oder aktualisieren
/usr/share/ar-manager/update.sh --check   # nur prüfen
/usr/share/ar-manager/update.sh --force   # neu installieren
/usr/share/ar-manager/uninstall.sh        # Advanced Renamer entfernen
```

## Entfernen

Advanced Renamer entfernst du im Manager mit **Deinstallieren**. Auf Wunsch löscht das Skript auch Build-Reste und deine Einstellungen.

Den Manager selbst entfernst du so:

```bash
sudo dnf remove ar-manager
sudo dnf copr remove mordu/ar-manager
```

Advanced Renamer bleibt dabei installiert.

## Hilfe bei Problemen

**„Kein Terminal gefunden“.** Der Manager braucht Ptyxis (Standard in Fedora Workstation) oder GNOME Terminal: `sudo dnf install ptyxis`

**`GDK unhandled event type` im Terminal.** Die Meldung kommt von Advanced Renamer selbst, ist harmlos und hat keinen Einfluss auf die Funktion.

**Etwas anderes?** Melde es gern als [Issue](https://github.com/mordu646/advancedrenamer-rpm/issues), am besten mit der Ausgabe aus dem Terminal.

<details>
<summary><b>Ohne COPR: direkt aus dem Repo starten</b></summary>

```bash
sudo dnf install python3-gobject gtk4 libadwaita
git clone https://github.com/mordu646/advancedrenamer-rpm.git
cd advancedrenamer-rpm
./ar-manager.sh
```

`./update.sh` und `./uninstall.sh` funktionieren hier auch ohne Fenster.

**Mit selbst geladener `.deb`:**

```bash
./install.sh /pfad/zu/advancedrenamer_4_30_amd64.deb
```

Ohne Pfad sucht das Skript die Datei in `~/Downloads`.

</details>

<details>
<summary><b>Was im Hintergrund passiert</b></summary>

1. `update.sh` liest die Download-Seite des Herstellers und sucht die neueste Version.
2. Das `.deb` landet in `~/.cache/advancedrenamer-rpm`. Der Hersteller nennt keine Prüfsumme. Das Skript verlässt sich deshalb auf HTTPS und prüft, ob die Datei ein gültiges Advanced-Renamer-Paket der erwarteten Version ist.
3. `build-rpm.sh` entpackt es in einem temporären Ordner und baut mit `rpmbuild` ein RPM in `~/rpmbuild`. Alle Dateien der `.deb` sind unverändert enthalten, auch die Lizenzdatei.
4. DNF installiert das RPM. Bis dahin bleibt die alte Version unangetastet.
5. Ältere `.deb`- und `.rpm`-Dateien von Advanced Renamer werden gelöscht, die neuesten bleiben liegen.

</details>

<details>
<summary><b>Dateien in diesem Repo</b></summary>

| Datei | Zweck |
|---|---|
| `ar-manager.py`, `ar-manager.sh` | der AR Manager |
| `update.sh` | sucht, lädt, baut und installiert die neueste Version |
| `build-rpm.sh`, `advancedrenamer.spec` | machen aus der `.deb` ein RPM |
| `install.sh` | baut und installiert aus einer selbst geladenen `.deb` |
| `uninstall.sh` | entfernt das Paket, auf Wunsch auch Build-Reste und Einstellungen |
| `packaging/` | RPM-Paket, Menüeintrag und Icon für den AR Manager |
| `PRUEFEN.md` | Checkliste zum Testen |

</details>

## Lizenz

Die Skripte stehen unter der [MIT-Lizenz](LICENSE) © mordu, ohne Gewähr. Für Advanced Renamer selbst gilt sie nicht:

- Es gelten die [Lizenzbedingungen](https://www.advancedrenamer.com/license) und die [Datenschutzhinweise](https://www.advancedrenamer.com/privacy) des Herstellers.
- Kostenlos ist es nur für gelegentliche private Nutzung. Bei häufiger Nutzung ist eine persönliche Lizenz nötig, Unternehmen, Behörden und gemeinnützige Organisationen brauchen eine kommerzielle.
- Jeder baut das RPM aus seiner eigenen, offiziellen `.deb` und nur für das eigene System. Gib das gebaute RPM bitte nicht weiter.

---
by **mordu** · [wiki.mordulab.bid](https://wiki.mordulab.bid)
