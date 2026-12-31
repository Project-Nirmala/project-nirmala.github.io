pkgname=nircc-toolchain
pkgver=0.1
pkgrel=67
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r67.tar.gz"
sha256="1f120cd642edc570bdcf7b135fdbdc6c12353adf24acacd2b2407155099918df"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
