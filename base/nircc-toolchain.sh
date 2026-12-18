pkgname=nircc-toolchain
pkgver=0.9
pkgrel=33
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r33.tar.gz"
sha256="d91341ddea799b4ffa3eb294dc4faa3a0b115995ea4460db81685be0f7a7c985"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
