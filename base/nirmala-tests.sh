pkgname=nirmala-tests
pkgver=0.9
pkgrel=49
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r49.tar.gz"
sha256="3be94f9ac31d1d5abb49670a872ba3a6f8b661ff60052b4d2f8a6978565ce2a2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
