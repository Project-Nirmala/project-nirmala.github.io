pkgname=nirmala-tests
pkgver=0.9
pkgrel=44
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r44.tar.gz"
sha256="ecb023b5bc31a755725f5ed1d079ac7fdb9c9ac6809cd6ef4c76d4400566b568"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
