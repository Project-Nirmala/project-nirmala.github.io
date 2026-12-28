pkgname=nircc-toolchain
pkgver=0.1
pkgrel=62
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r62.tar.gz"
sha256="9db8db9547565070203c50d59e41c2e4b5fed68ca5ba4d140dc9b51b3764661c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
