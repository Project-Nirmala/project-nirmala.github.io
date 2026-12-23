pkgname=nircc-toolchain
pkgver=0.9
pkgrel=43
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r43.tar.gz"
sha256="df9a06a144645d59637272b01fa6873e203ee9203bd34548f6f1cec8ae98e2fb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
