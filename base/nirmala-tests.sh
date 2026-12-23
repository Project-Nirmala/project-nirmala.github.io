pkgname=nirmala-tests
pkgver=0.9
pkgrel=43
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r43.tar.gz"
sha256="f3a1df716a09ece04f983ab8bd5007850d9d35593d9cae352c56bef2b3fb889e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
