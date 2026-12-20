pkgname=awk-bin
pkgver=0.9
pkgrel=36
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r36.tar.gz"
sha256="6299be244041e732d737a4a9b35faf35a8acdfb38f98283ecbfe1900adcab3d1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
