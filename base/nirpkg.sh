pkgname=nirpkg
pkgver=0.9
pkgrel=35
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r35.tar.gz"
sha256="bdfcbe6b9ad6598c2d8979b38bd939d4977bdc1f0e798c484e61678e1c0a9fc0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
