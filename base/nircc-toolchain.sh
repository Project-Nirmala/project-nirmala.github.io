pkgname=nircc-toolchain
pkgver=0.9
pkgrel=36
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r36.tar.gz"
sha256="aadb8ccc225721b186192a045a45bc856d1f5edee2994c5c2c2b8baea7e200d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
