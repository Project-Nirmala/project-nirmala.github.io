pkgname=ca-certificates
pkgver=0.9
pkgrel=49
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r49.tar.gz"
sha256="4e47e9677c3fc9463a3178286293a5a8e4dd1b70e49342fddc3c1737540e2a6b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
