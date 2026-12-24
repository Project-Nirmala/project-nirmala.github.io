pkgname=nirmala-libc
pkgver=0.9
pkgrel=1
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r1.tar.gz"
sha256="1240dedc4cc7f709c375bdfb9e67034a7a28da231c10e12b5516676e98bc0c21"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
