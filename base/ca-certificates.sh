pkgname=ca-certificates
pkgver=0.9
pkgrel=44
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r44.tar.gz"
sha256="6f61ab3149d078e911fe5953011034c718f03a075fc00f765883aa1e213e7d4f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
