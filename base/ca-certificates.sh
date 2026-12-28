pkgname=ca-certificates
pkgver=0.1
pkgrel=62
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r62.tar.gz"
sha256="5f6c617d5e066c86a437ceb561809c0269a4895aeaeeedec6683c57c00e79a53"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
