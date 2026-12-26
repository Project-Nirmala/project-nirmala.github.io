pkgname=ca-certificates
pkgver=0.9
pkgrel=49
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r49.tar.gz"
sha256="abfff291453fbaf4b3d7293baabf9bde92c0952e728ad2c66840da3388358491"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
