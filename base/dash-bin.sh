pkgname=dash-bin
pkgver=0.9
pkgrel=34
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r34.tar.gz"
sha256="7dc1fdb9c2585607c73b206e9dc0ae2904be2298b243f1546c3c82c30c75732b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
