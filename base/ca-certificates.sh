pkgname=ca-certificates
pkgver=0.9
pkgrel=34
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r34.tar.gz"
sha256="bfeec1b4bfb58a150773286d3fcd4885eed8246a713bdbe33649920d22589e44"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
