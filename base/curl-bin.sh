pkgname=curl-bin
pkgver=0.1
pkgrel=62
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r62.tar.gz"
sha256="b827a57ce9e99c7e8ba1db879b9cc7ee454d09cb71e3bfabb82b6bf4b4320085"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
