pkgname=curl-bin
pkgver=0.9
pkgrel=36
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r36.tar.gz"
sha256="3cde614bb0d308e78a9e806d57a23c6f984d6e34f3cd4bf8856ae2eeaacf3c83"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
