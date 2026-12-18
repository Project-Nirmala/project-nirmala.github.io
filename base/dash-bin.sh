pkgname=dash-bin
pkgver=0.9
pkgrel=33
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r33.tar.gz"
sha256="862c58de22c51d6c4d5b8059b19e916d0469b3973444315455ab12ad821c672e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
