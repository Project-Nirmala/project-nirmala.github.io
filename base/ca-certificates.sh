pkgname=ca-certificates
pkgver=0.1
pkgrel=73
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r73.tar.gz"
sha256="c20fc6c41c5ad84005ad12cda2d26f1d91e8bc95eaca74aa9d3c42aa325b5af0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
