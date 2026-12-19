pkgname=nircc-toolchain
pkgver=0.9
pkgrel=35
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r35.tar.gz"
sha256="4a668eb8018eba2656844a65eae7fa25ec6616a5c8e5862a2266d0933bbca36e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
