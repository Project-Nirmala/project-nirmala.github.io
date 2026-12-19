pkgname=wget
pkgver=0.9
pkgrel=35
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r35.tar.gz"
sha256="0b7754cc521decbb28a55a0b48cc7eaeed1eb852d09e62d506b24cb04395bd44"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
