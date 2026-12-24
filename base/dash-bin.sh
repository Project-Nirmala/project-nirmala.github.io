pkgname=dash-bin
pkgver=0.9
pkgrel=1
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r1.tar.gz"
sha256="a7d2cd86d03755bb5ff718bea805fc7f2ce398dd3238743953d88b69eaba9bbd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
