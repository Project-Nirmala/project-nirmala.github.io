pkgname=nircc-toolchain
pkgver=0.9
pkgrel=49
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r49.tar.gz"
sha256="9d6d23de3029a94bd7057aa6e65be3b3fee2ec4e152f57a7fafa04c3193efeb4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
