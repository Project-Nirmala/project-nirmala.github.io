pkgname=nircc-toolchain
pkgver=0.9
pkgrel=51
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r51.tar.gz"
sha256="a4c06caadced44f12b2b1bff04df7d31b3b26f48017674c02ebf8fcc995ef835"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
