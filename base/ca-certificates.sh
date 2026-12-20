pkgname=ca-certificates
pkgver=0.9
pkgrel=36
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r36.tar.gz"
sha256="2634541269694ff44da31b6985b040c985912f2f0d816eaf18720a007a7b43ce"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
