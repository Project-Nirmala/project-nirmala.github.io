pkgname=nirpkg
pkgver=0.9
pkgrel=35
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r35.tar.gz"
sha256="76a7eea10c582b2bc46add5be8cad74dd42b9e31d53049811b826527519b8208"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
