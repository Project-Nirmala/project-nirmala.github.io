pkgname=nirmala-libc
pkgver=0.9
pkgrel=44
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r44.tar.gz"
sha256="ded5ff8c97dd1676b1c766d6b547759989cd6c027819efeddfa2f8615fbc2ff8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
