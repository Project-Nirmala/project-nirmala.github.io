pkgname=gzip-bin
pkgver=0.9
pkgrel=47
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r47.tar.gz"
sha256="538b40e5a68644edfc2e618fe670b3068f50fbc28b9b97b81d3b7d4f929c6bef"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
