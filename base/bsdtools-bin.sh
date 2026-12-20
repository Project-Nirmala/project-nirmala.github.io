pkgname=bsdtools-bin
pkgver=0.9
pkgrel=36
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r36.tar.gz"
sha256="999362b120c97244afdd1c754e68228f985c13c2dcea3c1e2c70eff684b93112"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
