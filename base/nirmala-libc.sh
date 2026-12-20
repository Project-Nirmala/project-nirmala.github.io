pkgname=nirmala-libc
pkgver=0.9
pkgrel=36
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r36.tar.gz"
sha256="bd1ea681e32ca4bac6462cf51231ebf15b8d5897d8d04d7a0e6c999d63679f11"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
