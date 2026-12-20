pkgname=nirmala-tests
pkgver=0.9
pkgrel=36
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r36.tar.gz"
sha256="58b6d55d9a0e625546360cd5ed91af414f6f9036a7a2180e77e0c86fc4e1831b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
