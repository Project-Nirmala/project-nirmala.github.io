pkgname=nirmala-tests
pkgver=0.9
pkgrel=49
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r49.tar.gz"
sha256="a3688b1ac1eb52a63112b7c01a9ba63953532a52ae49e6975439081b7b4908f6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
