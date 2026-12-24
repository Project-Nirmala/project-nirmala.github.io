pkgname=sbase-bin
pkgver=0.9
pkgrel=47
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r47.tar.gz"
sha256="5d207dc53a6d5180357037c84e7e31a4dbcf1616d07c87e0b4e06239906bc3b9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
