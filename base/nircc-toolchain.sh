pkgname=nircc-toolchain
pkgver=0.1
pkgrel=63
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r63.tar.gz"
sha256="633b795588ef7153fd48aac43b63bab085a56d9b36a557c44f0e30f5a9218684"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
