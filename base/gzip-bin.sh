pkgname=gzip-bin
pkgver=0.9
pkgrel=47
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r47.tar.gz"
sha256="1f30f67abc12d1d2074cfcb5bba2769b1eb9dd85b62e37d760cfb05b11371d7c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
