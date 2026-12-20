pkgname=nirpkg
pkgver=0.9
pkgrel=36
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r36.tar.gz"
sha256="ee35c19f583e4c24a6a9734dad5f6f2168e0400d05d32943baab4a2c2c8ac812"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
