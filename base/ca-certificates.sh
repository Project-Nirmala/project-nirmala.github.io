pkgname=ca-certificates
pkgver=0.1
pkgrel=63
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r63.tar.gz"
sha256="0d8ebee2e30fec7864a46b42cd7cc78fad0bdfd2ee441d12b5780b6aec8bf614"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
