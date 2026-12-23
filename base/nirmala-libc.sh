pkgname=nirmala-libc
pkgver=0.9
pkgrel=44
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r44.tar.gz"
sha256="d5b9d3f340c00ed2d5b8c41dda9fd32f09203de6f7c6f6d5e10cc916ca373b45"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
