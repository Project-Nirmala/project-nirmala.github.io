pkgname=nirmala-base
pkgver=0.1
pkgrel=73
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r73.tar.gz"
sha256="c3450115aa63ccebb1d29d1f4712be20e30a52923ffa9056ed0fdbe3f706bbd1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
