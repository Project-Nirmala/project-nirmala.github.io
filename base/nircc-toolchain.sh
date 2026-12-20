pkgname=nircc-toolchain
pkgver=0.9
pkgrel=36
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r36.tar.gz"
sha256="6817e28b7670c3ed452879a9276dc8792cde58302b829e3e2535ec4836104c59"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
