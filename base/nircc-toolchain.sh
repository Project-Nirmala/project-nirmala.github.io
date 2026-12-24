pkgname=nircc-toolchain
pkgver=0.9
pkgrel=1
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r1.tar.gz"
sha256="e15f2d2383bc3614c2c96a93d557011c4a252be44007fed57ad5e06982dd2008"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
