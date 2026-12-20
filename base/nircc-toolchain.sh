pkgname=nircc-toolchain
pkgver=0.9
pkgrel=36
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r36.tar.gz"
sha256="84996da447b31104f02975df3983dead435f7058bad1a3bd7fb8f46603639c2a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
