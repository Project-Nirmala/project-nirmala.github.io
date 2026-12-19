pkgname=dash-bin
pkgver=0.9
pkgrel=34
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r34.tar.gz"
sha256="c82e513a9b72e9831c07359327a7d151fa38a5ee404ed89e3ddb8d205353760a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
