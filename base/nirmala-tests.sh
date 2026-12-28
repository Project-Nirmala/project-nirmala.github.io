pkgname=nirmala-tests
pkgver=0.9
pkgrel=61
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r61.tar.gz"
sha256="c4cddb27ed1cd8466bca8f08af9cef4d7e1ff7c2b45c41c4c9e84ae1c706de32"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
