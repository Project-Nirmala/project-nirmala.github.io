pkgname=nircc-toolchain
pkgver=0.1
pkgrel=68
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r68.tar.gz"
sha256="315c7259e626f0d02077b4e982573c7f2b7af91222e11d808103ac45374cf481"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
