pkgname=curl-bin
pkgver=0.1
pkgrel=62
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r62.tar.gz"
sha256="2824fded550a5ade951abb33385a30f087aaf83a1350c8537164b92260035201"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
