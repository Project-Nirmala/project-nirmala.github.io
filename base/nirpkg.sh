pkgname=nirpkg
pkgver=0.9
pkgrel=43
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r43.tar.gz"
sha256="009a2c69c9d9da371fccb3eb33bd0252c5aad9a7e6d0451e66fd9f0eced2b3d1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
