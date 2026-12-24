pkgname=curl-bin
pkgver=0.9
pkgrel=1
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r1.tar.gz"
sha256="07a96eeb5789dbfaa90c606ea79b0e5d23fe2da187f43910f129ac374785c26d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
