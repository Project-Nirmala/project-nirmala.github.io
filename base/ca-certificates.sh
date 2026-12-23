pkgname=ca-certificates
pkgver=0.9
pkgrel=44
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r44.tar.gz"
sha256="198a7a2feec2e8f62c9b89d781ebc43dab5657203d0fde4e4c30e6f2f6038b6c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
