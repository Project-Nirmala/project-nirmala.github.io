pkgname=dash-bin
pkgver=0.9
pkgrel=47
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r47.tar.gz"
sha256="3b1be938560b4c69e2ec8f276c3a23cb883f21c2defe236059814886200da4ff"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
