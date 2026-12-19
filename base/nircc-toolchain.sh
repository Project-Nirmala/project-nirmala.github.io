pkgname=nircc-toolchain
pkgver=0.9
pkgrel=35
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r35.tar.gz"
sha256="d154e61f25061a1865adf8e336ca143019c93fdfa80271286d014a0f5a13d862"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
