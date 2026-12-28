pkgname=nirmala-kernel
pkgver=0.1
pkgrel=62
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r62.tar.gz"
sha256="9571b5c8cdfa11b85eccbb1d7bc2a6b10d669be16a135520931ea5049209a6b6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
