pkgname=nirmala-libc
pkgver=0.9
pkgrel=47
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r47.tar.gz"
sha256="3238c19a1e88ee001b5c6aa82557cc85b197e4c7846d148ab13263048dfe37f6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
