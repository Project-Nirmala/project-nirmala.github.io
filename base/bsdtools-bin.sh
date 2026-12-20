pkgname=bsdtools-bin
pkgver=0.9
pkgrel=36
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r36.tar.gz"
sha256="e36cbd81e2a1707e10d4422b99ab6fc24195722f6fcf5512cb68b6b8c1891e24"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
