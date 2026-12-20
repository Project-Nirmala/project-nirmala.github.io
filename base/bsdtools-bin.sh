pkgname=bsdtools-bin
pkgver=0.9
pkgrel=35
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r35.tar.gz"
sha256="efd08d9d5abb2e4095b3307ad13d650258ced35ffaafcb9d0a21917d8b771384"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
