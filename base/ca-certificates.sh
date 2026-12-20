pkgname=ca-certificates
pkgver=0.9
pkgrel=35
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r35.tar.gz"
sha256="9cd03c74da9042f99ae2a7db00aadc76fbf167808cb3e847241d839511129734"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
