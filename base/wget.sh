pkgname=wget
pkgver=0.9
pkgrel=35
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r35.tar.gz"
sha256="bc403b6ce15de3de62dbda5b1a9d62e6e4ce21e9591a2d4f66ea4fec8bf38d3b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
