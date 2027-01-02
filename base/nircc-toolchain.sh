pkgname=nircc-toolchain
pkgver=0.1
pkgrel=73
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r73.tar.gz"
sha256="39970fcdf1d66419a06da8cfd6debab0912744ef87588bb2f41b3b7b64e45e72"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
