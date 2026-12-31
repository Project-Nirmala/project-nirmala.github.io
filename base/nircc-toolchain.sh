pkgname=nircc-toolchain
pkgver=0.1
pkgrel=69
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r69.tar.gz"
sha256="b1443e2cf4c244469f6a6652788bdd0966b73a073751aa182b1bf037daac332d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
