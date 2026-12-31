pkgname=gzip-bin
pkgver=0.1
pkgrel=72
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r72.tar.gz"
sha256="bde4cadb0e82412ac0ed5c5579bd4eb369958ba4f1250887fea96106d606538d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
