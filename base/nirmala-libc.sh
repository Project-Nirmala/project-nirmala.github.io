pkgname=nirmala-libc
pkgver=0.9
pkgrel=47
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r47.tar.gz"
sha256="8fc9e5a1892ae945121db7bc4586b115d3cf7701d22ab257ab81c68562ca9dcd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
