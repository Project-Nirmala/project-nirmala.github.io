pkgname=ca-certificates
pkgver=0.9
pkgrel=34
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r34.tar.gz"
sha256="10f7de719076741627e7246f10fe38bb902943ecf5b7025d7d4f6232db4bda6d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
