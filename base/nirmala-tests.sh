pkgname=nirmala-tests
pkgver=0.9
pkgrel=35
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r35.tar.gz"
sha256="20246ab132921818977b6e06c6550f6b973425e9ace7168a83826e13f56c164e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
