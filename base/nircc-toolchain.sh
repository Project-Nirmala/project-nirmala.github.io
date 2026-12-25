pkgname=nircc-toolchain
pkgver=0.9
pkgrel=49
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r49.tar.gz"
sha256="f8bb7158c96ca680d4f5a221cca198c15e921d158022c62227caaea213aeca91"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
