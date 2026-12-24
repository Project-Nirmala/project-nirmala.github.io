pkgname=nirmala-libc
pkgver=0.9
pkgrel=47
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r47.tar.gz"
sha256="fad6777bd1ac8d87b75cdb984c0ffd82b78e96113979b6a521d8d6121b97c897"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
