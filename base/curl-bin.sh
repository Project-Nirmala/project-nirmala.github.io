pkgname=curl-bin
pkgver=0.9
pkgrel=35
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r35.tar.gz"
sha256="4286ca2fe6ee67cdd8889a04b7771e604fa3b20b06d8d09f1a6baa8a7a321d5a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
