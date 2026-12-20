pkgname=nirmala-tests
pkgver=0.9
pkgrel=36
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r36.tar.gz"
sha256="96850d640c5c9119f0ffc5a6a52d409c116c0ab76fe35859c4082253d4a1815d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
