pkgname=curl-bin
pkgver=0.1
pkgrel=62
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r62.tar.gz"
sha256="2c2871a814570294bfab6f7cf005a5f3504d333ee2e8b90cdfb023dffc7f8463"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
