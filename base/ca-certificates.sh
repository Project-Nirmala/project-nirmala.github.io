pkgname=ca-certificates
pkgver=0.9
pkgrel=1
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r1.tar.gz"
sha256="e6ffcc5580a7b205bd132bb865a69a45a166b771ff69ec40ab207117f4818146"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
