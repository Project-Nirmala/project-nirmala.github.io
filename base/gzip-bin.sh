pkgname=gzip-bin
pkgver=0.1
pkgrel=62
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r62.tar.gz"
sha256="d5a242dbba2790cea930ce028efaff79dae2966fc750df846fe1336639abfc5e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
