pkgname=oksh-bin
pkgver=0.9
pkgrel=51
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r51.tar.gz"
sha256="6334960bc1d08b4f01cd7b134feb49e38185fa65f6dca26d9c076d5598180519"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
