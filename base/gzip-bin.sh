pkgname=gzip-bin
pkgver=0.9
pkgrel=33
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r33.tar.gz"
sha256="8ce713510b39cabd3d824c5af06bae44a8ed1445bc2d09649e22773de6d12150"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
