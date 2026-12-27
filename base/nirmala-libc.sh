pkgname=nirmala-libc
pkgver=0.9
pkgrel=52
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r52.tar.gz"
sha256="5fce9a0fe07dc83e700e3359e3fdb6b04571cbb43ba4b74b1ae3d36c2e9c6b19"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
