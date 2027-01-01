pkgname=nirmala-tests
pkgver=0.1
pkgrel=72
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r72.tar.gz"
sha256="a9ae307149b57fde98aec3895a447687af931e5a5e194d95cfefe7758041b1ba"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
