pkgname=nirmala-tests
pkgver=0.9
pkgrel=43
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r43.tar.gz"
sha256="1f633abf56e80b4bf74e8bde3aa1dbf1cad335515653843f8c035587a4dde131"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
