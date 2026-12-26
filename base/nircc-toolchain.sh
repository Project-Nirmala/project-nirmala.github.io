pkgname=nircc-toolchain
pkgver=0.9
pkgrel=51
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r51.tar.gz"
sha256="798ae57676ebd7aef6a9714a3bb2907d4e5e79ddcfb90461ee8d9ac15b761906"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
