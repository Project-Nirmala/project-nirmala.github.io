pkgname=nircc-toolchain
pkgver=0.1
pkgrel=72
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r72.tar.gz"
sha256="1f4f7bc7f2a2d9acc749f0b8e394c43d4df3ae0cc2a69df58faae617ee02c908"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
