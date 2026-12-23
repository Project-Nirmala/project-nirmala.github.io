pkgname=nircc-toolchain
pkgver=0.9
pkgrel=44
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r44.tar.gz"
sha256="8c4d4152642203b0922bef2a5bfc2fb9aa334525da0615aa572aa1f6b4c33b24"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
