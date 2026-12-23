pkgname=gzip-bin
pkgver=0.9
pkgrel=43
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r43.tar.gz"
sha256="d2e4c1b62050febcbc758abde3046fd31d392f399e45bfde57d535466dfe78c0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
