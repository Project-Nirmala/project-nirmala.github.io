pkgname=gzip-bin
pkgver=0.1
pkgrel=72
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r72.tar.gz"
sha256="f72eb2e031607c5a19761daedefb3b41695bed9803fb38ded055fe4e4948031d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
