pkgname=nircc-toolchain
pkgver=0.9
pkgrel=34
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r34.tar.gz"
sha256="5a94fffb3fff094210d1508964828865448f8c54af86e70ab64ced29eb11f3a0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
