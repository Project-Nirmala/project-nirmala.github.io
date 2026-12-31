pkgname=nirmala-tests
pkgver=0.1
pkgrel=70
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r70.tar.gz"
sha256="f693a6f9c1c649993b3f6171815a6c7cf5ee1ecd76a1500abdfc1f5aba1d57b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
