pkgname=nirmala-base
pkgver=0.9
pkgrel=43
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r43.tar.gz"
sha256="fe94366f7ed3b125d7e8fbdb0c1811485779c7b002d98078f705a528efbc35c7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
