pkgname=nirmala-tests
pkgver=0.9
pkgrel=49
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r49.tar.gz"
sha256="3e86b6b0cab7680caf812371079188ba77b1d188cf7b22a9c63857547b8d23c7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
