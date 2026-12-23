pkgname=nircc-toolchain
pkgver=0.9
pkgrel=44
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r44.tar.gz"
sha256="faf73356e228b47dd8ab674532599bd5850578c03334c2611065bc08368afd4f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
