pkgname=nircc-toolchain
pkgver=0.1
pkgrel=63
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r63.tar.gz"
sha256="dad196d011e648e6e99f0ff7caad8067ba5d6d8f9fd0de42f7ea54bc1c8bb6b5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
