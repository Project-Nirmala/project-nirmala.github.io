pkgname=dash-bin
pkgver=0.9
pkgrel=43
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r43.tar.gz"
sha256="4259914a0fc7a6ec8cdcb09efc4f27f4a9c595faa81111788e11dcee58189c8b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
