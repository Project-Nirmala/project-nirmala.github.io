pkgname=nirmala-libc
pkgver=0.9
pkgrel=56
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r56.tar.gz"
sha256="9c0d98681566764470f3a945ba49d21a9d7a394f38d005c67ad12ee12a5a98b4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
