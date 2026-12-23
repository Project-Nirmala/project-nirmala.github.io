pkgname=nirmala-tests
pkgver=0.9
pkgrel=44
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r44.tar.gz"
sha256="3b1386e27341613860652149304a5a4f8785cdc65dcdfd9d1215daeb46dd7027"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
