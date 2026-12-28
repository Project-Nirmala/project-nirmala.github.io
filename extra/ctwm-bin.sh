pkgname=ctwm-bin
handle=ctwm
pkgver=4.1.0
pkgrel=1
pkgdesc="Claude's tab window manager, an extended twm (prebuilt)"
depends="xz yacc xorgproto libx11 libxcb libxau libxdmcp libxext libice libsm libxt libxmu libxpm st xorg-server"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-ctwm-4.1.0-1/ctwm-4.1.0-1-x86_64.tar.gz"
sha256="30edbf713b27e3bbb4bb4ae9841fcaf60f9c6a7ca25ec1a710ce14c31707190d"

build() {
    :
}

package() {
    cp -R "$srcdir/ctwm-4.1.0-1/." "$pkgdir/"
}
