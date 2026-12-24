pkgname=nirmala-base
pkgver=0.9
pkgrel=47
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r47.tar.gz"
sha256="5bf871d376948ff9ce314ddae19a2a4172b26ffd1088c5a9a7e0c2f02c260ee6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
