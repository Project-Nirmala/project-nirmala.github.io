pkgname=nirmala-tests
pkgver=0.9
pkgrel=51
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r51.tar.gz"
sha256="e227c11eed663cedd12bfeb9887488c0e6d3a09b3ba276383b0400497309e1aa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
