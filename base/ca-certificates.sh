pkgname=ca-certificates
pkgver=0.1
pkgrel=72
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r72.tar.gz"
sha256="a2867ec7b63ca8966b47997f82779a090b09e05f8f2a56bec20b2c4ec4ba6de0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
