pkgname=nircc-toolchain
pkgver=0.9
pkgrel=44
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r44.tar.gz"
sha256="00bf0cb68b69c3c3efa3bf3c735651566cf568fc349ac0e51b9e46c810fa63ba"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
