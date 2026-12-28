pkgname=ca-certificates
pkgver=0.1
pkgrel=62
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r62.tar.gz"
sha256="d81d308957ae27c3bc8fc8784d4b80e8e04a534399cec9a36030751b83078259"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
