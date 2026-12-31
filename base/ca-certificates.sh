pkgname=ca-certificates
pkgver=0.1
pkgrel=70
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r70.tar.gz"
sha256="151fa149b88d78a2ab12cb94c77a35758411efa2588c5b578ec8fc480399a1a8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
