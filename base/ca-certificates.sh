pkgname=ca-certificates
pkgver=0.9
pkgrel=49
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r49.tar.gz"
sha256="5cb5f113c1922569cb642ea83fe2266e7b056209954fa267f6b50b00ed720aa9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
