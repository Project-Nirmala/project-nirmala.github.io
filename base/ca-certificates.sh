pkgname=ca-certificates
pkgver=0.9
pkgrel=52
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r52.tar.gz"
sha256="b98a17bb8355b43ac38fccd201fd9ee1a203e331b6870e986b85ecd1389f52be"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
