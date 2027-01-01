pkgname=ca-certificates
pkgver=0.1
pkgrel=72
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r72.tar.gz"
sha256="0b80205a8adb7bc7b6f93cb12268e4a4e440dffc3fc4703f94476b4b7abf565a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
