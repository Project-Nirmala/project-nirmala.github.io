pkgname=nircc-toolchain
pkgver=0.9
pkgrel=1
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r1.tar.gz"
sha256="74aaa8a6bd8ff1389d874c620838dd8120a0280404e4551a77024acf6e7776c8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
