pkgname=sbase-bin
pkgver=0.9
pkgrel=44
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r44.tar.gz"
sha256="c777648ca8e1e762fa27373ce62e5b5ee952d6d900c00f1e9fb6db496d487716"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
