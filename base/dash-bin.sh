pkgname=dash-bin
pkgver=0.9
pkgrel=44
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r44.tar.gz"
sha256="a0dd7fd1e35feeb29043c371ecf639e76ad023d43e577b1d36ee09d7477cd9d4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
