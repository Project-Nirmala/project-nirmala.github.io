pkgname=ca-certificates
pkgver=0.9
pkgrel=49
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r49.tar.gz"
sha256="5dfb7158246bbd67e0d744375ac46feae84182b2b6900dcf20fb64b41b94aab2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
