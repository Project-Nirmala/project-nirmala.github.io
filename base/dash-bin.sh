pkgname=dash-bin
pkgver=0.9
pkgrel=36
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r36.tar.gz"
sha256="ba8551b394d419852c0db0e0ddcde9964bbeeb5f1dccf6d53acdc01002a46b12"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
