pkgname=ca-certificates
pkgver=0.9
pkgrel=35
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r35.tar.gz"
sha256="6dbdedd2790debd323551bf1a4010f55ca13be26efa22bfdb7f787d94b5a403c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
