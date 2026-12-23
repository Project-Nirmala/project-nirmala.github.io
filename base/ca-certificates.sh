pkgname=ca-certificates
pkgver=0.9
pkgrel=43
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r43.tar.gz"
sha256="61dcd5c7061167eb6ea1f7d7fb3230a32220985aac75465d0092c5d73af515dd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
