pkgname=ca-certificates
pkgver=0.1
pkgrel=72
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r72.tar.gz"
sha256="a1c4ef8a6d9ec4fdaa4e83a0f936ac2dde72666ce75c068faf791045fa2e79d8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
