pkgname=awk-bin
pkgver=0.9
pkgrel=52
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r52.tar.gz"
sha256="9813adea6bb8c5058f98fafdf253edd6137f2dc068bce3318a9a3e7957c28efd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
