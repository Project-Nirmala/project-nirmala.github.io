pkgname=ca-certificates
pkgver=0.9
pkgrel=47
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r47.tar.gz"
sha256="af7053a8ac6311422b000c5efea3b52996f352bd3ad2d352b425b67dc43d33a2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
