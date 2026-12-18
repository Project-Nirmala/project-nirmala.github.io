pkgname=dash-bin
pkgver=0.9
pkgrel=33
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r33.tar.gz"
sha256="a1cf913e028ee70d9f1bcf1da86c7c8928da4a5ea9870026c63321206da7bd90"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
