pkgname=curl-bin
pkgver=0.9
pkgrel=51
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r51.tar.gz"
sha256="14464e63daa8c29796232ed030037a8ac5b6c6433fa06b30be1818cc5b1dbee2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
