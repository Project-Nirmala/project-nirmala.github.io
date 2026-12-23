pkgname=gzip-bin
pkgver=0.9
pkgrel=43
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r43.tar.gz"
sha256="23f07f0f75cb720c3e1c3fc39c8e7e7bcf20e57d1b12dcd74d2ff4c1c6de9be3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
