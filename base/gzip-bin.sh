pkgname=gzip-bin
pkgver=0.9
pkgrel=49
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r49.tar.gz"
sha256="9fbe008854df48b1a968dbe08d524dcae3ac3ad24cdfa8f534b30c9d948e379b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
