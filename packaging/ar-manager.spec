%global app_id io.github.mordu646.ARManager

Name:           ar-manager
Version:        1.0.1
Release:        1%{?dist}
Summary:        GTK4 application to install and update Advanced Renamer on Fedora
License:        MIT
URL:            https://github.com/mordu646/advancedrenamer-rpm
Source0:        https://github.com/mordu646/advancedrenamer-rpm/archive/refs/tags/v%{version}.tar.gz
BuildArch:      noarch

BuildRequires:  desktop-file-utils
BuildRequires:  libappstream-glib

Requires:       python3
Requires:       python3-gobject
Requires:       gtk4
Requires:       libadwaita
Requires:       hicolor-icon-theme
Requires:       curl
Requires:       rpm-build
Requires:       rpmdevtools
Requires:       dpkg

%description
AR Manager is an unofficial GTK4/libadwaita graphical frontend for installing,
updating, and removing Advanced Renamer on Fedora. It downloads the official
Debian package directly from the vendor and builds a local RPM; this package
does not contain or redistribute Advanced Renamer.

%prep
%autosetup -n advancedrenamer-rpm-%{version}

%build
# The application consists of interpreted Python and shell scripts.

%install
install -d %{buildroot}%{_datadir}/ar-manager
install -pm 0755 ar-manager.py ar-manager.sh update.sh uninstall.sh build-rpm.sh \
    %{buildroot}%{_datadir}/ar-manager/
install -pm 0644 advancedrenamer.spec LICENSE \
    %{buildroot}%{_datadir}/ar-manager/
install -d %{buildroot}%{_bindir}
cat > %{buildroot}%{_bindir}/ar-manager <<'WRAPPER'
#!/bin/sh
exec /usr/share/ar-manager/ar-manager.sh "$@"
WRAPPER
chmod 0755 %{buildroot}%{_bindir}/ar-manager
install -Dpm 0644 packaging/%{app_id}.desktop \
    %{buildroot}%{_datadir}/applications/%{app_id}.desktop
install -Dpm 0644 packaging/%{app_id}.metainfo.xml \
    %{buildroot}%{_metainfodir}/%{app_id}.metainfo.xml
install -Dpm 0644 packaging/ar-manager.svg \
    %{buildroot}%{_datadir}/icons/hicolor/scalable/apps/%{app_id}.svg

%check
desktop-file-validate %{buildroot}%{_datadir}/applications/%{app_id}.desktop
appstream-util validate-relax --nonet %{buildroot}%{_metainfodir}/%{app_id}.metainfo.xml

%files
%{_bindir}/ar-manager
%{_datadir}/ar-manager/
%{_datadir}/applications/%{app_id}.desktop
%{_metainfodir}/%{app_id}.metainfo.xml
%{_datadir}/icons/hicolor/scalable/apps/%{app_id}.svg
%license %{_datadir}/ar-manager/LICENSE

%changelog
* Fri Dec 25 2026 mordu <https://wiki.mordulab.bid> - 1.0.1-1
- Fix missing status icon on Fedora 45.

* Fri Dec 25 2026 mordu <https://wiki.mordulab.bid> - 1.0-1
- Initial package.
