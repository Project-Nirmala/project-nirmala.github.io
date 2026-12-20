pkgname=gzip-bin
pkgver=0.9
pkgrel=36
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r36.tar.gz"
sha256="ce158c78418a4908b36839d9f64259931993227e7a676d39309f4ebb9722fb0e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
