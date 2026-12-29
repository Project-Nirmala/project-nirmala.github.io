pkgname=nirpkg
pkgver=0.1
pkgrel=62
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r62.tar.gz"
sha256="56c7ed1816c1d3c8d4912b5317cfb9c32c914bf9aece2cfccf211a6dd339b655"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
