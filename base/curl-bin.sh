pkgname=curl-bin
pkgver=0.9
pkgrel=49
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r49.tar.gz"
sha256="6d1d68d2fa4107dc3048264c94bfb6a774f7ddcb8360b54d6c980868aa992054"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
