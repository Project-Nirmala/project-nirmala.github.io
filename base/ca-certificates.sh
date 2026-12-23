pkgname=ca-certificates
pkgver=0.9
pkgrel=44
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r44.tar.gz"
sha256="0b7b7b7285a01bbf4d8590799adf808beb4a78d8c1b1ffbf0ba12254172b2793"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
