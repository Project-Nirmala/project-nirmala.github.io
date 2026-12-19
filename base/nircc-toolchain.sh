pkgname=nircc-toolchain
pkgver=0.9
pkgrel=34
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r34.tar.gz"
sha256="0420219d1f5343e2bf6dcc39b5aacef150cf3f8ab24f4b589a201a011722755c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
