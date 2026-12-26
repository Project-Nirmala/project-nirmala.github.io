pkgname=nirmala-tests
pkgver=0.9
pkgrel=51
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r51.tar.gz"
sha256="3e417233dde605b9ee38a980460866992c9d567f9a88df92e3b457e6338e664c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
