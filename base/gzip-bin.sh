pkgname=gzip-bin
pkgver=0.9
pkgrel=36
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r36.tar.gz"
sha256="995f014ce79c33c133f6a445a89eff92a908a6dbd2e0ca25a2b7deb2a3c31362"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
