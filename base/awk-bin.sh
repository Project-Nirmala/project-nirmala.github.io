pkgname=awk-bin
pkgver=0.9
pkgrel=36
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r36.tar.gz"
sha256="2fc85653d2dd6522180acbdcd3ad9f58ec7379bc705dec5adae1d072d0a7cad4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
