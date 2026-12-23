pkgname=bsdtools-bin
pkgver=0.9
pkgrel=43
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r43.tar.gz"
sha256="44cf6f482e82a09970830a0d167cbcc0c5e156ba1d12e9df93fe3c9850c30c6c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
