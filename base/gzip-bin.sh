pkgname=gzip-bin
pkgver=0.1
pkgrel=62
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r62.tar.gz"
sha256="78bc0fc8daa4e69a1c5499c0109cbaade509b1fc998b1ad1fed0fefa3a836db3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
