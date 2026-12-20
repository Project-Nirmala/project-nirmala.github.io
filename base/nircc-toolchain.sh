pkgname=nircc-toolchain
pkgver=0.9
pkgrel=36
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r36.tar.gz"
sha256="b2492788544abb6edbbf9dbc3b0c2bbabf71dc9c23f9b86ec97cde7f5dae7517"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
