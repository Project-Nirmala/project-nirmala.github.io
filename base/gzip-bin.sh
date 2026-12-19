pkgname=gzip-bin
pkgver=0.9
pkgrel=35
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r35.tar.gz"
sha256="e56080ea24b668ebec30787f133c4ddafc217185bb32f87ad8c8d5bf1706a5ca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
