pkgname=ca-certificates
pkgver=0.9
pkgrel=1
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r1.tar.gz"
sha256="afa29ff1de210e29dbee2ebaf2744928ecfef0c8856e37cadcfecb6ac60fb232"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
