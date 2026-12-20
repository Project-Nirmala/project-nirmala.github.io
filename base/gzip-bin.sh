pkgname=gzip-bin
pkgver=0.9
pkgrel=36
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r36.tar.gz"
sha256="3f8939e273a3c805dbc32fe8c5f5ddebcb127587323f874ce1e18575a174f56e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
