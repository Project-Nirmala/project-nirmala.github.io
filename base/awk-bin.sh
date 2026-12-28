pkgname=awk-bin
pkgver=0.1
pkgrel=62
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r62.tar.gz"
sha256="b71d0ccdff57288b04ed4e133d405d31d596e74f27758406b6dd52274fc28b63"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
