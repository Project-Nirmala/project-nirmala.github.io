pkgname=bsdtools-bin
pkgver=0.9
pkgrel=1
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r1.tar.gz"
sha256="0e4d99c4cc622f2e48434074b6e19f55eff3b4a5bcf15e622b4ded9e917e9252"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
