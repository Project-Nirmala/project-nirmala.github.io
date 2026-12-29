pkgname=dash-bin
pkgver=0.1
pkgrel=64
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r64.tar.gz"
sha256="df44f74081886fc584c71d4934845aa359b1a664b13991120e0d54fe3a7cdf72"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
