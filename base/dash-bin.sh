pkgname=dash-bin
pkgver=0.9
pkgrel=47
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r47.tar.gz"
sha256="a15fadc7574b204b4794982bfe80a8994cac4de8ac9c2d235975e427aea7f918"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
