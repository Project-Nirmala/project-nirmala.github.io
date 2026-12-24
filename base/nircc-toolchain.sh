pkgname=nircc-toolchain
pkgver=0.9
pkgrel=1
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r1.tar.gz"
sha256="348db4e3ce68d61f6361d94482e3c9bb176affb9d33033e6993171d7e3002cec"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
