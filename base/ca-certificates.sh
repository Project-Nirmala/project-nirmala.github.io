pkgname=ca-certificates
pkgver=0.1
pkgrel=63
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r63.tar.gz"
sha256="d1102c1f9dc4e3e806f96123f79999c3b8b8442a07bf933281dce0cbad012ebf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
