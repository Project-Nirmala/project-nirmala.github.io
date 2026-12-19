pkgname=awk-bin
pkgver=0.9
pkgrel=35
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r35.tar.gz"
sha256="441a347508d02df52bcb78552fb7d6a40c50b3987f91ce440117cd3c3d804a64"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
