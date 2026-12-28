pkgname=gzip-bin
pkgver=0.9
pkgrel=61
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r61.tar.gz"
sha256="830ab0643be383c72a758adcc1f3eff0b473267404090721fe492a27c2b88cb2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
