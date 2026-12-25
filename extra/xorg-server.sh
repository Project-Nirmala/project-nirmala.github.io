pkgname=xorg-server
pkgver=21.1.12
pkgrel=2
pkgdesc="Xnirmala X server (xorg-server 21.1.12 with the Nirmala framebuffer DDX) and xkbcomp"
depends="devel xorgproto xtrans libxau zlib"
source="dist/xorg-nirmala-21.1.12.tar.gz"
sha256="34f97cf4c999341a176cb44ddd7783e8e087c59bfd801b80e968a286155d16a2"

build() {
    cd "$srcdir/xorg-nirmala-21.1.12"
    sh nirbuild.sh
}

package() {
    cd "$srcdir/xorg-nirmala-21.1.12"
    mkdir -p "$pkgdir/usr/bin" "$pkgdir/usr/share/X11"
    cp out/Xnirmala "$pkgdir/usr/bin/Xnirmala"
    cp out/xkbcomp "$pkgdir/usr/bin/xkbcomp"
    chmod 755 "$pkgdir/usr/bin/Xnirmala" "$pkgdir/usr/bin/xkbcomp"
    cp -r xkb/data "$pkgdir/usr/share/X11/xkb"
}
