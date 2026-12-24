pkgname=nirmala-tests
pkgver=0.9
pkgrel=1
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r1.tar.gz"
sha256="9cb32fb34c4bfb9c159a16b9b420ec28efcd815e72c971087f55e1445f668465"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
