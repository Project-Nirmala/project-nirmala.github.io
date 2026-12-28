pkgname=nirmala-libc
pkgver=0.1
pkgrel=62
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r62.tar.gz"
sha256="bc98949c1494114a6dd72dd3ba341f48769fffcf193c0cf7ba3d28b83e6e4dcd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
