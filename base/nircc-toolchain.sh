pkgname=nircc-toolchain
pkgver=0.9
pkgrel=47
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r47.tar.gz"
sha256="c7cb7d817a8dce506cef4081bef7bc9aa681d430ca94f227bf820e036c5de337"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
