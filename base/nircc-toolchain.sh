pkgname=nircc-toolchain
pkgver=0.9
pkgrel=33
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r33.tar.gz"
sha256="ac3a8bb8319ce7d5999e7b44d91d8a5c2b86308e03b6e5c617e0ee20af13d646"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
