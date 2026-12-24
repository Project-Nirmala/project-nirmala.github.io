pkgname=gzip-bin
pkgver=0.9
pkgrel=1
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r1.tar.gz"
sha256="20e87fbcc69f277a90b02522c8d708ce3cd4b24a7eaa850ca73a305ce54fd870"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
