pkgname=wget
pkgver=0.9
pkgrel=36
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r36.tar.gz"
sha256="a2fc4245ab1686dc6f786c92448c870b2171dc7beb0f68599fa8b5d30739a643"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
