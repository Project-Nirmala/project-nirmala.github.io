pkgname=nircc-toolchain
pkgver=0.9
pkgrel=47
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r47.tar.gz"
sha256="ffd8b8d50d3ab0a1ea2ed68170f9c4633e97e2d47bfae4b202d0b8f5ac2588c0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
