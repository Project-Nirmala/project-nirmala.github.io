pkgname=nircc-toolchain
pkgver=0.9
pkgrel=49
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r49.tar.gz"
sha256="9f280035c2498443f7c268beb9d02e00530e27bf3443a57b89347607f04de852"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
