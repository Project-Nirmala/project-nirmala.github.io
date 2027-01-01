pkgname=nircc-toolchain
pkgver=0.1
pkgrel=72
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r72.tar.gz"
sha256="14fde2f007b3e7020312bd69b290842702e6de259cc5c3946fc67ef2f671e6e3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
