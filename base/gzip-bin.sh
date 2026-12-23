pkgname=gzip-bin
pkgver=0.9
pkgrel=44
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r44.tar.gz"
sha256="681444c61f67d0303fe5fbfe74ea3742f82f10157a2612682be1429712954fc7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
