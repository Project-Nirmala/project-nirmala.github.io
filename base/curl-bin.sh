pkgname=curl-bin
pkgver=0.1
pkgrel=62
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r62.tar.gz"
sha256="efc57b3422ee852966356565c7c2111348924b84d96473bf1d86da33a81cfc7c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
