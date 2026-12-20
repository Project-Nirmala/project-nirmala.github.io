pkgname=dash-bin
pkgver=0.9
pkgrel=35
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r35.tar.gz"
sha256="749327abe56836e9955b24eabb51aa60f94925de2b53a36637b113de068814a9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
