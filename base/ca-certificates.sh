pkgname=ca-certificates
pkgver=0.1
pkgrel=62
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r62.tar.gz"
sha256="687765f795ec8bd5a29b091111d1cca5227778f5259ab4d4e1e9bbdf8be9cecd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
