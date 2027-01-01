pkgname=pango-bin
handle=pango
pkgver=1.50.14
pkgrel=2
pkgdesc="International text layout and rendering library (static) (prebuilt)"
depends="glib cairo freetype fontconfig fribidi harfbuzz"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-pango-1.50.14-2/pango-1.50.14-2-x86_64.tar.gz"
sha256="d27149832d173c2ca97eab32e0a4a9df7014f39b549165850ff57408388e48fa"

build() {
    :
}

package() {
    cp -R "$srcdir/pango-1.50.14-2/." "$pkgdir/"
}
