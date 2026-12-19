pkgname=gzip-bin
pkgver=0.9
pkgrel=35
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r35.tar.gz"
sha256="7f82e66519b66c8d3cbe764b33442372c6f82b06bbfcd474763e0593a7e09a4f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
