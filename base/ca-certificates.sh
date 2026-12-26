pkgname=ca-certificates
pkgver=0.9
pkgrel=51
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r51.tar.gz"
sha256="6e7af301354b399c088d7a401636da74c2361a52f4435a2121b99f2bbe550545"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
