pkgname=sbase-bin
pkgver=0.9
pkgrel=43
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r43.tar.gz"
sha256="85463e4d95a290d0245b3ed027f16f26932447d3c9edc8f71536512bca132e34"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
