pkgname=dash-bin
pkgver=0.9
pkgrel=49
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r49.tar.gz"
sha256="3bfaa1866eea9f18d4360778bb73973e99019d19d2fd1061d41c2a3d2ba9c4b1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
