pkgname=ca-certificates
pkgver=0.1
pkgrel=62
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r62.tar.gz"
sha256="48da149a03f2f609425ca37c0db93b5334c5aa73e187832d7cc247ac148314d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
