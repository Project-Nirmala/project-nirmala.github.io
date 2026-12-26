pkgname=dash-bin
pkgver=0.9
pkgrel=49
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r49.tar.gz"
sha256="ed71f5342c22f43780f254e514ef4bac9f78a5479dd72a74bb1e55a794096eb1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
