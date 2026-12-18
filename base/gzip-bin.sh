pkgname=gzip-bin
pkgver=0.9
pkgrel=33
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r33.tar.gz"
sha256="16a3d82bec5619d3bc08f047d38e05752cdb777c4515bf2f8ec5fe684925129b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
