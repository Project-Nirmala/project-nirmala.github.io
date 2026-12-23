pkgname=bsdtools-bin
pkgver=0.9
pkgrel=43
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r43.tar.gz"
sha256="813ee3e7b450060a4f1cb55901d4bb395835285bce026ccd671384dad706d290"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
