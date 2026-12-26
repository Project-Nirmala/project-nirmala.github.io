pkgname=nircc-toolchain
pkgver=0.9
pkgrel=49
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r49.tar.gz"
sha256="0bb5d4087e5590972c3931e69ab9147ce60212e39afab6e91943dc5404fd55b3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
