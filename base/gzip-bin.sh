pkgname=gzip-bin
pkgver=0.1
pkgrel=64
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r64.tar.gz"
sha256="3371852b1df6631469963de03931ed7b8f1c53a3097f23fa0ed58fc2b8712e98"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
