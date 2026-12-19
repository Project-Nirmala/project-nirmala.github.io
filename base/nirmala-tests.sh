pkgname=nirmala-tests
pkgver=0.9
pkgrel=34
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r34.tar.gz"
sha256="ded7c0c35bc7ea72dcf2e45c7f4cd2cded6ebff14e14694446d7de3b32fc6114"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
