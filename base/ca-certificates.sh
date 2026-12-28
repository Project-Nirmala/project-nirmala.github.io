pkgname=ca-certificates
pkgver=0.1
pkgrel=62
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r62.tar.gz"
sha256="8b50e7845ac42770f7b639a65fd560a79d5a969d0c8c8b4edc3e5b725e45bd38"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
