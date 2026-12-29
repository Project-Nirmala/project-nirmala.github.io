pkgname=nirmala-tests
pkgver=0.1
pkgrel=62
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r62.tar.gz"
sha256="343d99eb02e9aeb67ceee17daa2196aa4388d569ccb4da3ede1d82d8c6ccff8b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
