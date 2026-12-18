pkgname=ca-certificates
pkgver=0.9
pkgrel=33
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r33.tar.gz"
sha256="6134b307dfe29a85adac8a17200b056f380b94b0156a8d39a92a17061f027d38"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
