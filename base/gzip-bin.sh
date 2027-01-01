pkgname=gzip-bin
pkgver=0.1
pkgrel=73
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r73.tar.gz"
sha256="f19f9688d0786d1a36665fd302d8cd0857d0a1a3948c925314b646491a46034b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
