pkgname=nirmala-libc
pkgver=0.9
pkgrel=35
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r35.tar.gz"
sha256="02584bb2dbea19e0ef9459db1762dff8d46bfe38564ccd6ae9b160bac51c6b31"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
