pkgname=nirmala-base
pkgver=0.9
pkgrel=49
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r49.tar.gz"
sha256="e5f030f2e46ecac35acebef270610eb3fbb6b09f5c3865da2d033d21baf312b4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
