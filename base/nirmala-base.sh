pkgname=nirmala-base
pkgver=0.9
pkgrel=36
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r36.tar.gz"
sha256="7aae4d40f6df47fb06493e633ecd09bb79bed7b1d666a47d7d66727725e0d5a8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
