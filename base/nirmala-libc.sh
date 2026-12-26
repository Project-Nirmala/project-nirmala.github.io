pkgname=nirmala-libc
pkgver=0.9
pkgrel=51
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r51.tar.gz"
sha256="b0560cffb7ca330e956499176cf8a6aa02e54189a8cd8942d92c7d6ef47b21fe"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
