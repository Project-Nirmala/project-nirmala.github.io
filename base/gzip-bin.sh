pkgname=gzip-bin
pkgver=0.9
pkgrel=34
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r34.tar.gz"
sha256="6ee147d6ecd20968212ede39badab52afe4e72226d83047a5273eb0097b75255"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
