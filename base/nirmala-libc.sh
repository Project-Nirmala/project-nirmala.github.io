pkgname=nirmala-libc
pkgver=0.1
pkgrel=68
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r68.tar.gz"
sha256="369707f9d3ad0b985aa8ad1e293c8e13eb383fcc08f7715bf2d66a655f0a748e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
