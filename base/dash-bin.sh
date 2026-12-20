pkgname=dash-bin
pkgver=0.9
pkgrel=36
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r36.tar.gz"
sha256="7a61af8c71d3a35bef75e1c62cbb76bff481826ea0a81e2592500a167808be50"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
