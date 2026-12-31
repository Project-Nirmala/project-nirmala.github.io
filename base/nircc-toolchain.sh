pkgname=nircc-toolchain
pkgver=0.1
pkgrel=70
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r70.tar.gz"
sha256="ef5c688ac67dd3e633ac5feb381cc13f0b36257dc8bc266338ad706b23918137"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
