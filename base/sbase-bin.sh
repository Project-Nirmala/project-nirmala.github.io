pkgname=sbase-bin
pkgver=0.9
pkgrel=35
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r35.tar.gz"
sha256="c74ef103ca1e163d71e5c585f95b933e65edeb5d4141a6de85c9610355667a3e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
