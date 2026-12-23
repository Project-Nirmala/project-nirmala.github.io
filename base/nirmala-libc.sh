pkgname=nirmala-libc
pkgver=0.9
pkgrel=43
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r43.tar.gz"
sha256="3608622faa0643fcbd5f2d1e6aeb6df6077f01096c04b35e6f14f26cbe94c0f2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
