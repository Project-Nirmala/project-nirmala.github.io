pkgname=curl-bin
pkgver=0.9
pkgrel=36
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r36.tar.gz"
sha256="cecf7eb942f7f66c3f699e5576d9545fe3b76b8f2ea8a26f5d462a0b0c511438"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
