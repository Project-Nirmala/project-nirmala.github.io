pkgname=dash-bin
pkgver=0.9
pkgrel=36
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r36.tar.gz"
sha256="c25adbfb5f65a563fb398c5835f5effa409c8d1bafb5fc43f67ad1bbd491356a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
