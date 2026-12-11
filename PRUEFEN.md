# Prüfanleitung – Advanced Renamer RPM

Getestet von: ______  Fedora-Version: ______ (`cat /etc/fedora-release`)

## 1. Vorbereitung
- Offizielle `advancedrenamer_4_30_amd64.deb` von https://www.advancedrenamer.com/ herunterladen (nach `~/Downloads`).
- Repo klonen:

```bash
gh repo clone mordu646/advancedrenamer-rpm
cd advancedrenamer-rpm
```

## 2. Installieren
```bash
./install.sh                       # sucht die .deb in ~/Downloads
# oder
./install.sh /pfad/zu/advancedrenamer_4_30_amd64.deb
```

## 3. Prüfen (bitte abhaken)
- [ ] Paket installiert: `rpm -q advancedrenamer`
- [ ] Dateien vorhanden: `rpm -ql advancedrenamer`
- [ ] Abhängigkeiten ok: `rpm -V advancedrenamer` (keine Ausgabe = ok)
- [ ] Start aus dem Terminal: `$(rpm -ql advancedrenamer | grep '/usr/bin/' | head -n1)`
      Fehlermeldungen bitte notieren.
- [ ] Startmenü-Eintrag und Icon erscheinen (ggf. ab- und wieder anmelden)
- [ ] Desktop-Datei gültig: `desktop-file-validate /usr/share/applications/advancedrenamer.desktop`
- [ ] Testlauf: ein paar Testdateien in einem Testordner umbenennen
- [ ] Wayland oder X11? `echo $XDG_SESSION_TYPE` → ______

## 4. Deinstallieren
```bash
sudo dnf remove advancedrenamer
```
- [ ] Startmenü-Eintrag ist danach verschwunden

## 5. Rückmeldung
Ergebnis, Fedora-Version und Fehlerausgaben (Terminal) an mordu646 schicken.

## Deinstallation testen

    ./uninstall.sh
    rpm -q advancedrenamer    # erwartet: "Paket advancedrenamer ist nicht installiert"

Prüfen: Der Eintrag ist aus dem App-Menü verschwunden, `advancedrenamer` im Terminal wird nicht mehr gefunden.

## Bekannte harmlose Meldung

Beim Start aus dem Terminal erscheint mehrfach:

    ****** GDK unhandled event type ARenMain:TARenMain

Das ist eine Meldung des Programms selbst, kein Fehler des Pakets. Sie hat keinen Einfluss auf die Funktion.

## Funktionstest (Kernfunktion)

Getestet: 16 Dateien umbenannt, danach waren alle Dateien weiterhin intakt und nutzbar.
