pkgname=nircc-toolchain
pkgver=0.9
pkgrel=36
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r36.tar.gz"
sha256="d0e15ccae5e0aefb92c8a59b3ed88597c2f3ba978ea95df03d282fcf6e366752"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
