pkgname=nirmala-libc
pkgver=0.9
pkgrel=61
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r61.tar.gz"
sha256="add05ac90de73dc89e9c71935db757a779d93b05bc2e65ef75c17b9b43ce66d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
