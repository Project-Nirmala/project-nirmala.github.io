pkgname=nirpkg
pkgver=0.9
pkgrel=51
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r51.tar.gz"
sha256="c662641c32fa58f7530ad18c8173a207eafeaa22725d9ed375607d5808c8072a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
