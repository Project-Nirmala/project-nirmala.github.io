pkgname=wget
pkgver=0.9
pkgrel=34
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r34.tar.gz"
sha256="7f97e1f5420680fc3cbb150b2d612674ba26fcf5fb399616137a65d6b43615ae"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
