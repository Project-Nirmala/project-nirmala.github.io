pkgname=nirmala-tests
pkgver=0.9
pkgrel=43
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r43.tar.gz"
sha256="34c269b830b338febb9f55a1a770e4d3db83c9fe4a067bf6aa97af4ba5c8c340"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
