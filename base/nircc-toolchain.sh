pkgname=nircc-toolchain
pkgver=0.9
pkgrel=56
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r56.tar.gz"
sha256="d1039bc326765cd333b0ba06fce8652feb4e5751a31cadea6b0d529e2e0ef3d0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
