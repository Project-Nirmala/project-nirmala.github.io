pkgname=oksh-bin
pkgver=0.9
pkgrel=43
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r43.tar.gz"
sha256="2671d25260cbcde612d8e7f4f042903350898bc9d0ee69213d3ca833a6da4e40"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
