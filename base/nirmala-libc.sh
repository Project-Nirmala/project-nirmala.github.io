pkgname=nirmala-libc
pkgver=0.1
pkgrel=62
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r62.tar.gz"
sha256="b6e64d4384272fc06d832b079bab6b92e6ea53f54a9e4c65540c912057d29c1f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
