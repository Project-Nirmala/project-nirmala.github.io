pkgname=gzip-bin
pkgver=0.9
pkgrel=52
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r52.tar.gz"
sha256="39c6cb18bed8f1b58bb6d6118b6adf5a14de8b086f9dd503214fdb2fd0d78894"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
