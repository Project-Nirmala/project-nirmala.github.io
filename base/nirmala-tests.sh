pkgname=nirmala-tests
pkgver=0.1
pkgrel=62
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r62.tar.gz"
sha256="f92909f525566ac541ed27c35dc4da33a1a05f597d0350f2fcf494be7372e211"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
