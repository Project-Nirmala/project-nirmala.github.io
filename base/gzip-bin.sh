pkgname=gzip-bin
pkgver=0.9
pkgrel=36
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r36.tar.gz"
sha256="d9e6c935110b68072bc784bba2eed5be8c14204b101157311e63f2c58b0e7152"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
