pkgname=awk-bin
pkgver=0.1
pkgrel=72
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r72.tar.gz"
sha256="c28a367ad7303cc867bc883e077ed01ce7d3074842befcc1d76af3cec4422377"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
