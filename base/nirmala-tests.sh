pkgname=nirmala-tests
pkgver=0.9
pkgrel=47
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r47.tar.gz"
sha256="42f65a772feb394ba6e93464ff2bde5c123efdd2ccbf99c3ea56e86be0ef4f9c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
