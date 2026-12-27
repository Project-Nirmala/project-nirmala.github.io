pkgname=nirmala-core
pkgver=0.9
pkgrel=52
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r52.tar.gz"
sha256="d53bf553622110879fafd311be8c48e34641067f2062b3aaff3f5d3f692e65e4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
