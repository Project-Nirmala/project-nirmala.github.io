pkgname=nircc-toolchain
pkgver=0.1
pkgrel=62
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r62.tar.gz"
sha256="88ae7f376981401fbfd33b0c7393bb83ce5fedbda9c77939e2ae6c188b1db577"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
