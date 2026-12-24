pkgname=gzip-bin
pkgver=0.9
pkgrel=47
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r47.tar.gz"
sha256="3457a24804d8fcb819c2f86570a328fbf78e5a8b9cc9dc56c99fe82b451295a7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
