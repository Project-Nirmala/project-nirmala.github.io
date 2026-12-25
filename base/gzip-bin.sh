pkgname=gzip-bin
pkgver=0.9
pkgrel=49
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r49.tar.gz"
sha256="e2f41a2e205c7026defa9d1d4748b8294d886aa946c2c7e01a65ce62000ffcfd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
