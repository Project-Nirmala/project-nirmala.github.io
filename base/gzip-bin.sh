pkgname=gzip-bin
pkgver=0.9
pkgrel=1
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r1.tar.gz"
sha256="46fd4b802078835e080c1186756208b7077631649e0e00082354f8ad92b91c88"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
