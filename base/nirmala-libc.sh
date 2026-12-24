pkgname=nirmala-libc
pkgver=0.9
pkgrel=1
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r1.tar.gz"
sha256="3bc10a373dd7bcad08d43ccce30a74f8d6fb7f1817ca89a468b5fac9a60ce384"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
