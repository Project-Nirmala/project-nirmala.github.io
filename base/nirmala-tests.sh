pkgname=nirmala-tests
pkgver=0.9
pkgrel=44
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r44.tar.gz"
sha256="8fe2ae269b20303f3f4edc549f1985d9c9659566c5cdb083d0f6b021391cf738"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
