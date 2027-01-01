pkgname=nirmala-base
pkgver=0.1
pkgrel=72
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r72.tar.gz"
sha256="78f4340694088f187ff8dbac85029dc31e8142c5fbe0891407d46a01f56cc491"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
