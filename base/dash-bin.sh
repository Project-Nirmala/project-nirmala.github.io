pkgname=dash-bin
pkgver=0.9
pkgrel=36
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r36.tar.gz"
sha256="75fe224b6b4051fd00f752ac6fd81bb65d39c05f78bbbcc11aaac444652ae504"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
