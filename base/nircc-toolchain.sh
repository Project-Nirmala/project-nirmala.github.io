pkgname=nircc-toolchain
pkgver=0.1
pkgrel=72
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.1-r72.tar.gz"
sha256="2ee98adb2306da7d6d3e618bedb17f6ce4ca6392da2978b753d1c079878913b7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
