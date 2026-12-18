pkgname=nirmala-tests
pkgver=0.9
pkgrel=33
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r33.tar.gz"
sha256="279928e6c2e29040c554bbd36a5dbfba5c40338b8c01b5538c09aec62b6a032d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
