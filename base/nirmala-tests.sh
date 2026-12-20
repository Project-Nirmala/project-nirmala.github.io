pkgname=nirmala-tests
pkgver=0.9
pkgrel=36
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r36.tar.gz"
sha256="463bd7e58d1966f6ec4be4aea9678b97ead2f0cada016cc43a91de7cbb47929c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
