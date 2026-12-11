Name:           advancedrenamer
Version:        4.30.0
Release:        1%{?dist}
Summary:        Batch file renaming application
License:        LicenseRef-Proprietary
URL:            https://www.advancedrenamer.com/
Source0:        advancedrenamer-4.30.0.tar.gz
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

%posttrans
update-desktop-database -q %{_datadir}/applications &>/dev/null || :
update-mime-database %{_datadir}/mime &>/dev/null || :
gtk-update-icon-cache -q -t %{_datadir}/icons/hicolor &>/dev/null || :

%postun
update-desktop-database -q %{_datadir}/applications &>/dev/null || :
update-mime-database %{_datadir}/mime &>/dev/null || :
gtk-update-icon-cache -q -t %{_datadir}/icons/hicolor &>/dev/null || :

%files
%{_bindir}/*
%{_prefix}/lib/advancedrenamer
%{_datadir}/advancedrenamer
%{_datadir}/applications/advancedrenamer.desktop
%{_datadir}/icons/hicolor/128x128/apps/advancedrenamer.png
%{_datadir}/mime/packages/advancedrenamer.xml

%changelog
* Fri Dec 11 2026 mordu - 4.30.0-1
- Repackaged from upstream .deb
