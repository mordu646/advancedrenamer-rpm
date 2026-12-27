<p align="center">
  <img src="packaging/ar-manager.svg" width="96" alt="AR Manager icon">
</p>

# AR Manager for Fedora

**AR Manager** installs, updates and removes **Advanced Renamer** on Fedora. It downloads the official `.deb` directly from the vendor, builds an RPM from it on your computer and installs that with DNF.

🇩🇪 [Deutsche Version](README.de.md) · 📖 [Wiki](https://wiki.mordulab.bid) · 📦 [COPR](https://copr.fedorainfracloud.org/coprs/mordu/ar-manager/)

[![Written in: Python + Shell](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/python-shell-en.svg)](https://github.com/mordu646/advancedrenamer-rpm)
[![License: MIT](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/mit-en.svg)](LICENSE)
[![Buy Me a Coffee: mordu](https://raw.githubusercontent.com/mordu646/mordu646/main/assets/badges/buy-me-a-coffee.svg)](https://buymeacoffee.com/mordu)

> **Unofficial community project**, not affiliated with or supported by the vendor. Advanced Renamer is © Kim Jensen / Hulubulu Software.
> This repo and the COPR package contain only the manager and build scripts, not Advanced Renamer itself.

<p align="center">
  <img src="docs/screenshot.png" width="490" alt="AR Manager showing the installed and the newest version">
</p>

## Install

For Fedora 43, 44, 45 and Rawhide (x86_64):

```bash
sudo dnf copr enable mordu/ar-manager
sudo dnf install ar-manager
```

Then open **AR Manager** from your app menu and click **Installieren** (Install). A terminal opens and asks for your password when DNF needs it. Afterwards you will find **Advanced Renamer** in the app menu, or start it with `advancedrenamer`.

Tested with Fedora 45 and Advanced Renamer 4.30.

## Usage

The app is currently in German only; the table below translates the buttons.

The window shows which version is installed, which one the vendor currently offers and whether you are up to date. It checks at startup and when you press <kbd>F5</kbd>.

| Button | What it does |
|---|---|
| **Installieren** / **Aktualisieren** (Install / Update) | Gets the newest version if you don't have it yet |
| **Neu installieren** (Reinstall) | Builds and installs the newest version again, for example if something is broken |
| **Deinstallieren** (Uninstall) | Removes Advanced Renamer and asks separately about build leftovers and settings |

### Updates

- **Advanced Renamer** is updated from AR Manager. This does not happen automatically, nor through `dnf upgrade`.
- **AR Manager** itself arrives with your regular system updates (`sudo dnf upgrade`).

### In the terminal

```bash
/usr/share/ar-manager/update.sh           # install or update
/usr/share/ar-manager/update.sh --check   # only check
/usr/share/ar-manager/update.sh --force   # reinstall
/usr/share/ar-manager/uninstall.sh        # remove Advanced Renamer
```

## Remove

Remove Advanced Renamer with **Deinstallieren** in the manager. If you want, the script also deletes build leftovers and your settings.

To remove the manager itself:

```bash
sudo dnf remove ar-manager
sudo dnf copr remove mordu/ar-manager
```

Advanced Renamer stays installed.

## Troubleshooting

**"Kein Terminal gefunden" (no terminal found).** The manager needs Ptyxis (the default in Fedora Workstation) or GNOME Terminal: `sudo dnf install ptyxis`

**`GDK unhandled event type` in the terminal.** This message comes from Advanced Renamer itself, is harmless and does not affect how it works.

**Something else?** Please open an [issue](https://github.com/mordu646/advancedrenamer-rpm/issues), ideally with the terminal output.

<details>
<summary><b>Without COPR: run it straight from the repo</b></summary>

```bash
sudo dnf install python3-gobject gtk4 libadwaita
git clone https://github.com/mordu646/advancedrenamer-rpm.git
cd advancedrenamer-rpm
./ar-manager.sh
```

`./update.sh` and `./uninstall.sh` also work here without the window.

**With a `.deb` you downloaded yourself:**

```bash
./install.sh /path/to/advancedrenamer_4_30_amd64.deb
```

Without a path, the script looks for the file in `~/Downloads`.

</details>

<details>
<summary><b>What happens behind the scenes</b></summary>

1. `update.sh` reads the vendor's download page and looks up the newest version.
2. The `.deb` is saved to `~/.cache/advancedrenamer-rpm`. The vendor does not publish a checksum, so the script relies on HTTPS and checks that the file is a valid Advanced Renamer package of the expected version.
3. `build-rpm.sh` unpacks it in a temporary folder and builds an RPM in `~/rpmbuild` with `rpmbuild`. All files from the `.deb` are included unchanged, including the license file.
4. DNF installs the RPM. The old version is left alone until then.
5. Older Advanced Renamer `.deb` and `.rpm` files are deleted; the newest ones are kept.

</details>

<details>
<summary><b>Files in this repo</b></summary>

| File | Purpose |
|---|---|
| `ar-manager.py`, `ar-manager.sh` | AR Manager itself |
| `update.sh` | Finds, downloads, builds and installs the newest version |
| `build-rpm.sh`, `advancedrenamer.spec` | Turn the `.deb` into an RPM |
| `install.sh` | Builds and installs from a `.deb` you downloaded yourself |
| `uninstall.sh` | Removes the package and, if you want, build leftovers and settings |
| `packaging/` | RPM package, menu entry and icon for AR Manager |
| `PRUEFEN.md` | Test checklist (in German) |

</details>

## License

The scripts are [MIT](LICENSE) licensed © mordu, without warranty. This does not cover Advanced Renamer itself:

- The vendor's [license terms](https://www.advancedrenamer.com/license) and [privacy policy](https://www.advancedrenamer.com/privacy) apply.
- It is free only for occasional private use. Frequent use requires a personal license; companies, public authorities and non-profits need a commercial one.
- Everyone builds the RPM from their own official `.deb`, for their own system only. Please don't redistribute the RPM you build.

---
by **mordu** · [wiki.mordulab.bid](https://wiki.mordulab.bid)
