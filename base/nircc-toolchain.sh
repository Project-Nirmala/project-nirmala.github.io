pkgname=nircc-toolchain
pkgver=0.9
pkgrel=47
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r47.tar.gz"
sha256="98216ef42bf6cddc6df473f2c652b092611800b6f6c525e1bf32915c03e170a5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
