pkgname=nircc-toolchain
pkgver=0.9
pkgrel=52
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r52.tar.gz"
sha256="0016846fc23970db8b43d6f7c11887b7f13f2f4fac056dc2014933c16cac2247"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
