pkgname=nircc-toolchain
pkgver=0.1
pkgrel=71
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r71.tar.gz"
sha256="02d13da91fe329450edd35f891f861725030927fb603c970be08e4d169c46c0c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
