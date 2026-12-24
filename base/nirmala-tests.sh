pkgname=nirmala-tests
pkgver=0.9
pkgrel=1
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r1.tar.gz"
sha256="9ec36e8a15eba549b4cefd4212002e48b8587290eba837d3e6625ced4041134b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
