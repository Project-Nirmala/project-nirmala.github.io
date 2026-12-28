pkgname=nircc-toolchain
pkgver=0.1
pkgrel=62
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r62.tar.gz"
sha256="85dc18b2ccd7cc05ad614a9abdde966f994abc6779e3b54a55a750cd9393c429"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
