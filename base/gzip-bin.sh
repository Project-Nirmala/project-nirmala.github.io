pkgname=gzip-bin
pkgver=0.9
pkgrel=44
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r44.tar.gz"
sha256="2abad5a4856e538c3f26fe52921d98ecf22eadb84c3290dafd3035edb8478ffa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
