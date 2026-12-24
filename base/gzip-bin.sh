pkgname=gzip-bin
pkgver=0.9
pkgrel=47
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r47.tar.gz"
sha256="55759b88fe7d902caee39fe0e12485f122d6a9e0b217959eb49bcc46eceb053e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
