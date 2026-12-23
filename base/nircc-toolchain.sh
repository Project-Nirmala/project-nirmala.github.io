pkgname=nircc-toolchain
pkgver=0.9
pkgrel=44
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r44.tar.gz"
sha256="991cd1a7ca771b995d8012ba467e8aca7ab638b66fba581f7a302ce9666d5d0a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
