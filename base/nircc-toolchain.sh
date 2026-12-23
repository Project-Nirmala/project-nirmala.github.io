pkgname=nircc-toolchain
pkgver=0.9
pkgrel=43
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r43.tar.gz"
sha256="f5475c2f089c992d06d1162e8ea1e2d6af2d8d4fe9964bc17a7cbb8986b5e141"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
