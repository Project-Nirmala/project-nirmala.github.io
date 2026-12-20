pkgname=curl-bin
pkgver=0.9
pkgrel=36
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r36.tar.gz"
sha256="75f31a325051fd161fee7ac9919b7158f482b818c84ec05182b76346a7c5d82f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
