pkgname=nirmala-base
pkgver=0.1
pkgrel=62
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r62.tar.gz"
sha256="12279e4d32d7738db021e11c91fca109fcd0c5af10518154d345551b9244d446"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
