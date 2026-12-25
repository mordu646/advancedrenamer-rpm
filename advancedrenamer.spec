%{!?pkgver:%global pkgver 4.30.0}

Name:           advancedrenamer
Version:        %{pkgver}
Release:        1%{?dist}
Summary:        Batch file renaming application
License:        LicenseRef-Proprietary
URL:            https://www.advancedrenamer.com/
Source0:        advancedrenamer-%{pkgver}.tar.gz
ExclusiveArch:  x86_64

%global debug_package %{nil}
%global __os_install_post %{nil}

Requires:       gtk3
Requires:       glib2
Requires:       cairo
Requires:       pango
Requires:       gdk-pixbuf2
Requires:       atk
Requires:       harfbuzz
Requires:       perl
Requires:       curl
Requires:       ca-certificates
Requires:       shared-mime-info
Requires:       xdg-utils
Requires:       desktop-file-utils
Requires:       hicolor-icon-theme

%description
Advanced Renamer, aus dem offiziellen .deb neu verpackt (private Nutzung).

%prep
%setup -q -n payload

%build

%install
mkdir -p %{buildroot}/usr
cp -a usr/. %{buildroot}/usr/
# Dateiliste erzeugen, damit neue Dateien in späteren Versionen den Bau nicht abbrechen
find %{buildroot} \( -type f -o -type l \) \
    ! -path '*/usr/lib/advancedrenamer/*' ! -path '*/usr/share/advancedrenamer/*' \
    -printf '"/%%P"\n' > files.lst

%posttrans
update-desktop-database -q %{_datadir}/applications &>/dev/null || :
update-mime-database %{_datadir}/mime &>/dev/null || :
gtk-update-icon-cache -q -t %{_datadir}/icons/hicolor &>/dev/null || :

%postun
update-desktop-database -q %{_datadir}/applications &>/dev/null || :
update-mime-database %{_datadir}/mime &>/dev/null || :
gtk-update-icon-cache -q -t %{_datadir}/icons/hicolor &>/dev/null || :

%files -f files.lst
%{_prefix}/lib/advancedrenamer
%{_datadir}/advancedrenamer

%changelog
* Fri Dec 25 2026 mordu
- Version comes from the .deb, file list is generated

* Fri Dec 11 2026 mordu - 4.30.0-1
- Repackaged from upstream .deb
