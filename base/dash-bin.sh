pkgname=dash-bin
pkgver=0.9
pkgrel=47
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r47.tar.gz"
sha256="52a995e0f30bedbf822ca903e5ef906144525e5bf71e3304f2f2bdfc8af7e0b6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
