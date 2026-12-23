pkgname=dash-bin
pkgver=0.9
pkgrel=44
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r44.tar.gz"
sha256="c3fb9475ced63bab8cf9dcf83b87063e4f050c05fa3f62727a0a938c97ceaa64"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
