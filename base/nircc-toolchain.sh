pkgname=nircc-toolchain
pkgver=0.9
pkgrel=49
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r49.tar.gz"
sha256="fff4725fc46b4376c27266dcb7a63a60f265a43bd08432136ac488a90619c74c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
