pkgname=bsdtools-bin
pkgver=0.9
pkgrel=44
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r44.tar.gz"
sha256="913b58ca1003f064a40f29b5e309345ca814f5d4278b3e0eb599e551b703722f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
