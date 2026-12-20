pkgname=ca-certificates
pkgver=0.9
pkgrel=36
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r36.tar.gz"
sha256="01af4a417ba24c86533fcc2e9b1232af74e9a1440228a1b5c925e4e23ceeb9d9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
