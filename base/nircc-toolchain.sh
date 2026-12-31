pkgname=nircc-toolchain
pkgver=0.1
pkgrel=72
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r72.tar.gz"
sha256="e49618f549175b4e71994dd9da69d358b8132123636a6fc686275a7e682e1597"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
