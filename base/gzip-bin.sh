pkgname=gzip-bin
pkgver=0.9
pkgrel=34
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r34.tar.gz"
sha256="699d9a0012b03fbae978a7fd60b35c2bf7ad2a15a8ac31d318169e39743c87b0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
