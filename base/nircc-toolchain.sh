pkgname=nircc-toolchain
pkgver=0.1
pkgrel=62
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r62.tar.gz"
sha256="1fe9cef733e476db385bfcd18472fc98f0c1def0006e4fb400b8a8548aad0034"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
