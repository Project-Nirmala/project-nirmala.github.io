pkgname=nircc-toolchain
pkgver=0.9
pkgrel=43
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r43.tar.gz"
sha256="0256c6a45ca3386eb9b5ca96d275f1c503c402d13cb64f37dce14ef5619ddc00"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
