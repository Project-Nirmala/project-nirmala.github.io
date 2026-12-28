pkgname=gzip-bin
pkgver=0.1
pkgrel=62
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r62.tar.gz"
sha256="7d1e094fb79c6fefc876f22859dc167fafff96f8b5fae2acf6f3d50722d3ce99"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
