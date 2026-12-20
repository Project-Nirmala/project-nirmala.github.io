pkgname=wget
pkgver=0.9
pkgrel=36
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r36.tar.gz"
sha256="e66b331f160e10e2cfe389002e0cf1f251d5c81c4274946eab253b4c4bcdc9c6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
