pkgname=wget
pkgver=0.9
pkgrel=33
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r33.tar.gz"
sha256="9269ef174c4cd2bd7b007b0fa6c9ccd096e8c0278593209288c0085694d5736b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
