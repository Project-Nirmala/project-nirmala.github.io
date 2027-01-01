pkgname=nirmala-tests
pkgver=0.1
pkgrel=72
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r72.tar.gz"
sha256="47d64e1ed09a835b512aaab843e3715ab6b6f04384d0fe334352ebc47eedc137"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
