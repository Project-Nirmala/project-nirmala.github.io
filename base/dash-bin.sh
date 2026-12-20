pkgname=dash-bin
pkgver=0.9
pkgrel=36
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r36.tar.gz"
sha256="337dc8bac60ffa60dfe957a1afb9080dbbaa4fe0c347b261f16b0006b35d3ba9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
