pkgname=nirmala-base
pkgver=0.1
pkgrel=62
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r62.tar.gz"
sha256="1b553fc4fc674032c1dd9f3e9184f9b2a2020fcaa0ea9f4c6a569688c6e137af"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
