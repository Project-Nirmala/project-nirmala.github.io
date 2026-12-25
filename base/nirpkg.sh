pkgname=nirpkg
pkgver=0.9
pkgrel=49
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r49.tar.gz"
sha256="b902b0362042449a1220288be80068bc3e730dddbcbdaf895be8be1528b845cd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
