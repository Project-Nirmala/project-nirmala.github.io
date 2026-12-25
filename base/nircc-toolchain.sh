pkgname=nircc-toolchain
pkgver=0.9
pkgrel=47
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r47.tar.gz"
sha256="fc52865cdce6c2c60ac8d882151bfc5f21c89ac41341e44177117c1cb4b8d584"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
