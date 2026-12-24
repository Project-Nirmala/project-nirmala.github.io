pkgname=dash-bin
pkgver=0.9
pkgrel=47
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r47.tar.gz"
sha256="cfa67a4ba33858e7862a3cce4f22931fe04a3b3d6269f195188ec389697eb24f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
