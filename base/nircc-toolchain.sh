pkgname=nircc-toolchain
pkgver=0.1
pkgrel=66
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r66.tar.gz"
sha256="fcb9e272e20845471499e0a9ef47e8d6c9e53fda26106a6976f450150d49ce41"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
