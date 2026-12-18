pkgname=ca-certificates
pkgver=0.9
pkgrel=33
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r33.tar.gz"
sha256="fc21569f0ea9fb8ac0e08b6db11b86d752b46bee172f843f7ab7939d111b031a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
