pkgname=nirpkg
pkgver=0.1
pkgrel=66
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r66.tar.gz"
sha256="54b49fe53f247ffd757e668300b33fc12f8031a95776124c1b43c21a320003b7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
