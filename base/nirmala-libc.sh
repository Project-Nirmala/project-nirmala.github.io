pkgname=nirmala-libc
pkgver=0.1
pkgrel=66
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r66.tar.gz"
sha256="21cb16cf511d62e178f7b4876d0ab5360674ad9ebc06893593b63e421a9fb7a5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
