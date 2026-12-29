pkgname=gzip-bin
pkgver=0.1
pkgrel=63
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r63.tar.gz"
sha256="f239e4864322e6c46eb36f6f53685f68f1243dccf7928d2d3bf4c52d2181de40"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
