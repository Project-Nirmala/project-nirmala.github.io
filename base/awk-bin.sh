pkgname=awk-bin
pkgver=0.1
pkgrel=62
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r62.tar.gz"
sha256="d4d6e774f8dad87b2a0c3c641836e2745fea6237745964d8e97020ebe546efba"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
