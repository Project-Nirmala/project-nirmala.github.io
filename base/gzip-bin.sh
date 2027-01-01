pkgname=gzip-bin
pkgver=0.1
pkgrel=72
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r72.tar.gz"
sha256="1e4cc656b0133f1648dd23f30c1f6c9ee1119f242f9d5320de66a48b0671a9f1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
