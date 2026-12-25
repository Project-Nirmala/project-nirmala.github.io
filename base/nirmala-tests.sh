pkgname=nirmala-tests
pkgver=0.9
pkgrel=49
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r49.tar.gz"
sha256="ce12a253e745ad91c8a0c3e067fe1c2770af7c890c7261257db3535ce260fa47"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
