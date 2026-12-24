pkgname=nirmala-base
pkgver=0.9
pkgrel=47
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r47.tar.gz"
sha256="37f1bf6e33abf95534f408ecffd8b0ba9dc57e6192fc63da6c99d6b02c75a0ab"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
