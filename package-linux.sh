#!/usr/bin/env bash
# Builds RAVAM .deb and .rpm from dist/linux-unpacked without fpm/dpkg-deb.
set -euo pipefail
cd "$(dirname "$0")"
VER=1.3.0
SRC=$PWD/dist/linux-unpacked
OUT=$PWD/dist
W=$(mktemp -d)
ROOT=$W/root
mkdir -p $ROOT/opt/RAVAM $ROOT/usr/bin $ROOT/usr/share/applications $ROOT/usr/share/icons/hicolor/512x512/apps
cp -a $SRC/. $ROOT/opt/RAVAM/
chmod 4755 $ROOT/opt/RAVAM/chrome-sandbox 2>/dev/null || true
ln -s /opt/RAVAM/ravam $ROOT/usr/bin/ravam
cp build/icon.png $ROOT/usr/share/icons/hicolor/512x512/apps/ravam.png
cat > $ROOT/usr/share/applications/ravam.desktop <<D
[Desktop Entry]
Name=RAVAM
Comment=Rhythm of the Earth
Exec=/opt/RAVAM/ravam %U
Terminal=false
Type=Application
Icon=ravam
Categories=AudioVideo;Audio;
Keywords=sound;music;ambient;noise;
StartupWMClass=RAVAM
D

# ---- deb ----
DB=$W/deb; mkdir -p $DB/control
SIZE=$(du -sk $ROOT | cut -f1)
cat > $DB/control/control <<C
Package: ravam
Version: $VER
Architecture: amd64
Maintainer: SSK-BLUM <soorajacontec@gmail.com>
Installed-Size: $SIZE
Depends: libgtk-3-0 | libgtk-3-0t64, libnss3, libxss1, libxtst6, xdg-utils, libatspi2.0-0 | libatspi2.0-0t64, libuuid1, libnotify4
Section: sound
Priority: optional
Description: RAVAM - Rhythm of the Earth
 Generative sounds and music, synthesized live on your device. Works offline.
C
(cd $ROOT && tar --owner=0 --group=0 -cJf $DB/data.tar.xz .)
(cd $DB/control && tar --owner=0 --group=0 -czf $DB/control.tar.gz .)
echo 2.0 > $DB/debian-binary
rm -f $OUT/ravam_${VER}_amd64.deb
(cd $DB && ar rc $OUT/ravam_${VER}_amd64.deb debian-binary control.tar.gz data.tar.xz)

# ---- rpm ----
R=$W/rpm; mkdir -p $R/{BUILD,RPMS,SPECS}
cat > $R/SPECS/ravam.spec <<S
Name: ravam
Version: $VER
Release: 1
Summary: RAVAM - Rhythm of the Earth
License: Proprietary
AutoReqProv: no
Requires: gtk3, nss, libXScrnSaver, libXtst, xdg-utils, at-spi2-core, libnotify
%define _build_id_links none
%define __strip /bin/true
%define __os_install_post %{nil}
%description
Generative sounds and music, synthesized live on your device. Works offline.
%install
mkdir -p %{buildroot}
cp -a $ROOT/. %{buildroot}/
%files
/opt/RAVAM
/usr/bin/ravam
/usr/share/applications/ravam.desktop
/usr/share/icons/hicolor/512x512/apps/ravam.png
%post
update-desktop-database /usr/share/applications >/dev/null 2>&1 || true
S
rpmbuild -bb --quiet --define "_topdir $R" --define "_rpmdir $OUT" --define "_rpmfilename ravam-$VER-1.x86_64.rpm" $R/SPECS/ravam.spec
rm -rf $W
ls -lh $OUT/*.deb $OUT/*.rpm
