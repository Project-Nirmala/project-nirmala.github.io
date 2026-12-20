pkgname=nircc-toolchain
pkgver=0.9
pkgrel=35
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r35.tar.gz"
sha256="c604591573f2ebbe1d77a22ebdf8b134a5efa2f3e50349798162b29d66f42ae8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
