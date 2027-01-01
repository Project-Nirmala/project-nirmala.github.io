pkgname=curl-bin
pkgver=0.1
pkgrel=72
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r72.tar.gz"
sha256="8f0882051f29c16972cb33351829d2e340dc652346eafaab0dadb71f3c8ed977"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
