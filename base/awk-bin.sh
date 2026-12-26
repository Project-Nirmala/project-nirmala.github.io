pkgname=awk-bin
pkgver=0.9
pkgrel=51
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r51.tar.gz"
sha256="0e8f5688da34a211422256d2701543f403245063ce4c770999e72d1dfd55ee88"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
