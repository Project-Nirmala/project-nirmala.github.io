pkgname=evewm-bin
handle=evewm
pkgver=1.0
pkgrel=8
pkgdesc="Eve, a GTK 3 window manager for Papaya (prebuilt)"
depends="pkgconf gtk3 wysteria-terminal"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-evewm-1.0-8/evewm-1.0-8-x86_64.tar.gz"
sha256="8056e9a5274daf1b823757bfbdb7844a1cc92d7a724f088eab8cc0269df336f6"

build() {
    :
}

package() {
    cp -R "$srcdir/evewm-1.0-8/." "$pkgdir/"
}
