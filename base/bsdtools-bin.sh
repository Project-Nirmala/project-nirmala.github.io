pkgname=bsdtools-bin
pkgver=0.9
pkgrel=35
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r35.tar.gz"
sha256="f1cdfbb0f01bde75d60b4118bb8aa84d61c0c99518e31cebc330a371565c2b85"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
