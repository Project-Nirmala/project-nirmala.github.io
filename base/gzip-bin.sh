pkgname=gzip-bin
pkgver=0.9
pkgrel=36
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r36.tar.gz"
sha256="249cedc9082709c0ddad8c30477cf7458fcfc967c39d01c259d5105b14bc2b80"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
