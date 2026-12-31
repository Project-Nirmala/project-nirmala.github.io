pkgname=gzip-bin
pkgver=0.1
pkgrel=66
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r66.tar.gz"
sha256="d156f90d72f658e73d6bbc1b3f75ba4ee0c22f3d8ffc615f4af38b183751420d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
