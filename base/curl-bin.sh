pkgname=curl-bin
pkgver=0.9
pkgrel=47
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r47.tar.gz"
sha256="d6e5476904e54678dc3c550949af46bbb4aaaee8fdf99a1a0111ccf854fd4d8a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
