pkgname=nirmala-tests
pkgver=0.1
pkgrel=62
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r62.tar.gz"
sha256="32f0225fe51c6146a6cc9329791f23581a71f206db6858da304af96f84417714"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
