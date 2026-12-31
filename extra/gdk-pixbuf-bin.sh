pkgname=gdk-pixbuf-bin
handle=gdk-pixbuf
pkgver=2.42.12
pkgrel=1
pkgdesc="Image loading library with built-in PNG loader (static) (prebuilt)"
depends="glib libpng"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gdk-pixbuf-2.42.12-1/gdk-pixbuf-2.42.12-1-x86_64.tar.gz"
sha256="4b5b62bea4b77c6d21fb70b7e6a5aff4ff74aac9969aaa856737b199ede01a08"

build() {
    :
}

package() {
    cp -R "$srcdir/gdk-pixbuf-2.42.12-1/." "$pkgdir/"
}
