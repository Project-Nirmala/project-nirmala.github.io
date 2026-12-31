pkgname=nirmala-libc
pkgver=0.1
pkgrel=72
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r72.tar.gz"
sha256="a3f2d55b9d18fa232ecd16a4b4d4e544049c1f2c66629759e6869097c3d55482"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
