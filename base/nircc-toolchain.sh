pkgname=nircc-toolchain
pkgver=0.1
pkgrel=62
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r62.tar.gz"
sha256="c270cfe2c8b6e5dd94fd15f8a87489f062a5d039d09cbc061632f527d7b4a45d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
