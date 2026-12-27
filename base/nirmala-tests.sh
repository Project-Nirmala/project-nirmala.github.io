pkgname=nirmala-tests
pkgver=0.9
pkgrel=52
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r52.tar.gz"
sha256="a0428a4ca912851f1b9f045a8ee453e679d228f72a0ca0fac00249972eb0d7af"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
