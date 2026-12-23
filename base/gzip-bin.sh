pkgname=gzip-bin
pkgver=0.9
pkgrel=44
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r44.tar.gz"
sha256="415711c45493fc39f7408c62b479b4987aa55731e82621cd89ff45a2cc2c9f3d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
