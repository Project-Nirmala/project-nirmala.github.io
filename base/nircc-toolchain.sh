pkgname=nircc-toolchain
pkgver=0.1
pkgrel=64
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r64.tar.gz"
sha256="7a9b7c3dcac6761492b25c58f7cf699e1141372e6a593558a6c800d90176cea0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
