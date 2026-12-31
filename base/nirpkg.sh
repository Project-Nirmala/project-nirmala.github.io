pkgname=nirpkg
pkgver=0.1
pkgrel=68
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r68.tar.gz"
sha256="3fb5f084854def37ca740908586eab1850d817ef8f5a84ad54af50bb146fc860"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
