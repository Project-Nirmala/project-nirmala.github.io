pkgname=xorg-server-bin
handle=xorg-server
pkgver=21.1.12
pkgrel=2
pkgdesc="Xnirmala X server (xorg-server 21.1.12 with the Nirmala framebuffer DDX) and xkbcomp (prebuilt)"
depends="xorgproto xtrans libxau zlib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-xorg-server-21.1.12-2/xorg-server-21.1.12-2-x86_64.tar.gz"
sha256="1a327345795d59f23c61611491ab858e02ada4289944e05d7513721e785b1b33"

build() {
    :
}

package() {
    cp -R "$srcdir/xorg-server-21.1.12-2/." "$pkgdir/"
}
