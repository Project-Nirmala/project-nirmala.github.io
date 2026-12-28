pkgname=nirpkg
pkgver=0.9
pkgrel=61
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r61.tar.gz"
sha256="f5fc67aa0c20135c295936286193888cb7d990417576bf1542284bee0bf59567"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
