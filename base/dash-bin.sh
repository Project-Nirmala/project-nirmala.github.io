pkgname=dash-bin
pkgver=0.9
pkgrel=43
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r43.tar.gz"
sha256="eb5d864ca51021a766e84af1e73147944880a22d5468f5e30ce56c97959c9d08"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
