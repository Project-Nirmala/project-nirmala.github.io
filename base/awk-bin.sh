pkgname=awk-bin
pkgver=0.9
pkgrel=44
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r44.tar.gz"
sha256="211df1d1bb942e970a3800bb707096c61ead886ef37ce0a352d39eb823a788b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
