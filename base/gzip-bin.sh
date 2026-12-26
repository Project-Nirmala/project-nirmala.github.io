pkgname=gzip-bin
pkgver=0.9
pkgrel=51
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r51.tar.gz"
sha256="3c001e7f39fdecbdd5c70cd81b7b25d0465c27c84b2dddef86f2df82bba0580c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
