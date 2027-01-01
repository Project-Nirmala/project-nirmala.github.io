pkgname=ca-certificates
pkgver=0.1
pkgrel=72
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r72.tar.gz"
sha256="e9e176c86be0c74dfec411004ca2f0cdd2d876bbdfcf896f8fbab2cebffd8495"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
