pkgname=gzip-bin
pkgver=0.9
pkgrel=1
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r1.tar.gz"
sha256="963f2d5e7a3ff2af46aff0bbdf8fc60ba57411ac6a92fb88c492a15e17e31ff4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
