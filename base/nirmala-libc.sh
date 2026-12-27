pkgname=nirmala-libc
pkgver=0.9
pkgrel=51
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r51.tar.gz"
sha256="b9fbdcf614690d3d1f8be2ccdc9caa1a20b76f53ffb9ea2120c1bff06ca1a033"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
