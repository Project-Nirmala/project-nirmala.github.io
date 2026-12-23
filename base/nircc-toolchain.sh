pkgname=nircc-toolchain
pkgver=0.9
pkgrel=43
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r43.tar.gz"
sha256="d91658fac34724430673c8af60bd02f7bfc4131c4a85179de5ec7ab7db7bb5cb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
