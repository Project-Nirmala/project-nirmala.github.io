pkgname=nircc-toolchain
pkgver=0.1
pkgrel=72
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r72.tar.gz"
sha256="ff9b140c3cdf5484baa24da05e2b66bcbb360fdd047a3fef5c69abd4aac5fc48"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
