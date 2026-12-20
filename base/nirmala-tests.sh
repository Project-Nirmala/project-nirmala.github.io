pkgname=nirmala-tests
pkgver=0.9
pkgrel=36
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r36.tar.gz"
sha256="3d476bc59a028baeed11cc9acd9a784b3f8c90452983b5689f99e9f1e7d5bb58"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
