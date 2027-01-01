pkgname=gzip-bin
pkgver=0.1
pkgrel=72
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r72.tar.gz"
sha256="83c432785c2b784a789bdedb335142533e585011a517fec1708544491d16c725"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
