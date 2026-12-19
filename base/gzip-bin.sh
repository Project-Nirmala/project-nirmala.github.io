pkgname=gzip-bin
pkgver=0.9
pkgrel=34
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r34.tar.gz"
sha256="9ad2a497448144a18c9861d8a93408965761786911d74b7aa72500a24f42f09d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
