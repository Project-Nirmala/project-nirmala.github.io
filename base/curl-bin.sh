pkgname=curl-bin
pkgver=0.9
pkgrel=35
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r35.tar.gz"
sha256="a8a6d0e0aad73787debf37075e656661680cea9fd57dd63dfbd60be30214c8a1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
