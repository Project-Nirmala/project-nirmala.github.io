pkgname=wget
pkgver=0.9
pkgrel=35
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r35.tar.gz"
sha256="b011f984996fb917fc106711f5eef7d958a4cd0dbc7efc7567ee928b9d55c0db"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
