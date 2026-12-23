pkgname=nirpkg
pkgver=0.9
pkgrel=43
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r43.tar.gz"
sha256="c1916ad7338577d74247abbc53c46fff60d0a1c8f71bb8a45bc3c56e3e690f98"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
