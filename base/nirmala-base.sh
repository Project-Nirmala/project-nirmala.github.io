pkgname=nirmala-base
pkgver=0.9
pkgrel=35
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r35.tar.gz"
sha256="604c92d341329c32d4ea9a9e393a6224c0bfd84ac04a9a3ca67de970ec6f23bd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
