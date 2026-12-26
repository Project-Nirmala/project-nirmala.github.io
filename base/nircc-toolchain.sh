pkgname=nircc-toolchain
pkgver=0.9
pkgrel=51
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r51.tar.gz"
sha256="a5c1d9943b72a1daa57062805dd19dd72df2c7db01b3d70b0bc599b4982e3d27"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
