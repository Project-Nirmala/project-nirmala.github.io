pkgname=gzip-bin
pkgver=0.9
pkgrel=43
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r43.tar.gz"
sha256="5f8a84e0e73fe0cf19c5810195de02d9ee5cedfc2c3a9544b7e124b97c3d6199"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
