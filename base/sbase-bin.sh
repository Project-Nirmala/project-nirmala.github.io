pkgname=sbase-bin
pkgver=0.9
pkgrel=47
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r47.tar.gz"
sha256="2dc15ad8138adf18109de977be6b18d682bd67a8652c22c4229981535cb25e4e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
