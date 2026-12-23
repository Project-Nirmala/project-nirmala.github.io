pkgname=curl-bin
pkgver=0.9
pkgrel=44
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r44.tar.gz"
sha256="f96cdcd710ec7c22c392e7b048704cf2283c664793b057d328c6887ff0bf2567"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
