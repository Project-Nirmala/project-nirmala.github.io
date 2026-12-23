pkgname=nirmala-tests
pkgver=0.9
pkgrel=44
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r44.tar.gz"
sha256="6629a3166268cbf334c08cd7575aae57e8415a7483d70a01d37bc6b553a48cb4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
