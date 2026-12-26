pkgname=nircc-toolchain
pkgver=0.9
pkgrel=51
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r51.tar.gz"
sha256="d93d6a98a67df0d1d86c8b88205298abd2dea9a2e56b8cc12bab342c0a034b76"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
