pkgname=wget
pkgver=0.9
pkgrel=34
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r34.tar.gz"
sha256="26e10045009025017bab8707a84b2fffef74db283b867dbe79d593e768bcf0b8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
