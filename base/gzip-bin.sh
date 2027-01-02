pkgname=gzip-bin
pkgver=0.1
pkgrel=73
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r73.tar.gz"
sha256="d559b268ce7473d0d5e90492598ba1dbea115f0f322b9d9a508a0c739105e5e2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
