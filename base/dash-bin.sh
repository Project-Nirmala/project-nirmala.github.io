pkgname=dash-bin
pkgver=0.1
pkgrel=72
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r72.tar.gz"
sha256="9ec06442692109bb7ce377631551d60b8d068a5fb3f69186f2fd158ceab57112"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
