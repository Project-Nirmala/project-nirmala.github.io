pkgname=nirmala-libc
pkgver=0.9
pkgrel=44
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r44.tar.gz"
sha256="c0404228b382c52104acd37a008d4ad4899841926e731cd66649ee3d0a38a447"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
