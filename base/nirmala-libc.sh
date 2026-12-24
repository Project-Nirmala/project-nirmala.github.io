pkgname=nirmala-libc
pkgver=0.9
pkgrel=47
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r47.tar.gz"
sha256="6fdcb712c2b0158d10406652582e9c79e98857f8b55956721c426beffe02285d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
