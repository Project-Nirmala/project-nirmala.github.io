pkgname=ca-certificates
pkgver=0.9
pkgrel=36
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r36.tar.gz"
sha256="3e6c954ce24c765e9e24849e03f62b4052134223d485afef324999349960ee48"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
