pkgname=nirpkg
pkgver=0.1
pkgrel=62
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r62.tar.gz"
sha256="1a842d067f27afdb5fdb27364ad281553a0ba4e9e11ad665e8f4f7c5b375ced5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
