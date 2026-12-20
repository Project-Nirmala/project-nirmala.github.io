pkgname=nirmala-tests
pkgver=0.9
pkgrel=35
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r35.tar.gz"
sha256="57b4aa3936f9181ba0a74a1bf4fbdfffebe3cecbf08e509ad12508fed06870e3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
