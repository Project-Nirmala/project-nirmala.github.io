pkgname=gzip-bin
pkgver=0.1
pkgrel=68
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r68.tar.gz"
sha256="b994e26b4353210a51920b62ec85a876a4e57dfe2c649df2d5b6b5b44e13604a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
