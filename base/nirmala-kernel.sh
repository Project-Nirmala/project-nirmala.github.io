pkgname=nirmala-kernel
pkgver=0.9
pkgrel=36
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r36.tar.gz"
sha256="d3a604ed29a8f8d406e3e7931def83e9b28c9192bf288dc48e1810926505a35e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
