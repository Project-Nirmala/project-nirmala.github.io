pkgname=ca-certificates
pkgver=0.9
pkgrel=61
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r61.tar.gz"
sha256="d92e997ca44d25d8cb5e1aa47f705bea4018ba98ab04d37d05aac5e21d4384c6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
