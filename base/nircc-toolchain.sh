pkgname=nircc-toolchain
pkgver=0.1
pkgrel=73
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r73.tar.gz"
sha256="e407d4fbe6d6470a38c95c4c990137ee634d56a0b6c8168184d54978599791ed"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
