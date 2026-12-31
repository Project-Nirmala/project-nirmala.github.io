pkgname=ca-certificates
pkgver=0.1
pkgrel=72
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r72.tar.gz"
sha256="d5551ac5ac144cd0617c9b9b416d7337d03b7b2384d4aef51a1a65326e561566"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
