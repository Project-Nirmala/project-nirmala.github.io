pkgname=ca-certificates
pkgver=0.9
pkgrel=47
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r47.tar.gz"
sha256="552f4c08a2a0670f0aa27d7d93837a297d50277c3e5a9113713dda8ec3d7f754"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
