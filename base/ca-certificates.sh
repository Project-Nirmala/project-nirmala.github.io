pkgname=ca-certificates
pkgver=0.1
pkgrel=68
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r68.tar.gz"
sha256="158d42acfb1d2bf124170932aa15036d7e6093f0a9c6e968a513a0ab551ac300"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
