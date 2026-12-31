pkgname=gzip-bin
pkgver=0.1
pkgrel=70
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r70.tar.gz"
sha256="a15fc906c36c0cb8248fa8980d4b3010817a5cbf8d34881d8bbf14271e9e995c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
