pkgname=nirmala-libc
pkgver=0.1
pkgrel=62
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r62.tar.gz"
sha256="1b4936d256bf28b1e1f263eb6c9cc57293a3b4eddc14cbb0e5bdc78b30e20a3e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
