pkgname=ca-certificates
pkgver=0.9
pkgrel=36
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r36.tar.gz"
sha256="d9f8109b4373863004b2dff446cbc6ca0240175895f9f988f71d7c08c0c3cf36"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
