pkgname=nirmala-tests
pkgver=0.1
pkgrel=71
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r71.tar.gz"
sha256="41146be0a3ba8c8d253f78aa8a3e4edadbcae424201e50ec4ac86ab7695d55f8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
