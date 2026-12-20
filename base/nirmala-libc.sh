pkgname=nirmala-libc
pkgver=0.9
pkgrel=36
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r36.tar.gz"
sha256="e6aab82c13adc10600e79479206585d35e3855b573b0c99bb3ba429093dae357"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
