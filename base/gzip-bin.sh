pkgname=gzip-bin
pkgver=0.9
pkgrel=49
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r49.tar.gz"
sha256="a6d29476ebaf3a00469906876d3c81aea165d1e72b3eae69e3a61b73ebf4ba82"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
