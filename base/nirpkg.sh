pkgname=nirpkg
pkgver=0.9
pkgrel=44
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r44.tar.gz"
sha256="e406943aed525fcbdb2cff6af2c24ce5c80a7ba71f6476aac7054e739edde10f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
