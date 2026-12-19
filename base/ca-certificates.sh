pkgname=ca-certificates
pkgver=0.9
pkgrel=35
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r35.tar.gz"
sha256="f9d913bebf988a3227b1570c53e0f8b3bd84a75068911759d4acfddff9490659"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
