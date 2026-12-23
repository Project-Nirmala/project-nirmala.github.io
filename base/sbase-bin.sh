pkgname=sbase-bin
pkgver=0.9
pkgrel=43
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r43.tar.gz"
sha256="ddcd50370960584c54a6e969ed964ebf6add0e4c464b98a3c998902bce1558f7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
