pkgname=wget
pkgver=0.9
pkgrel=33
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r33.tar.gz"
sha256="979194005f5e0294824c2361f6a1d682cb6b15848bcce5f6a4768dcca7296fe1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
