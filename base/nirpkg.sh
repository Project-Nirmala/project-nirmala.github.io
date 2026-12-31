pkgname=nirpkg
pkgver=0.1
pkgrel=71
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r71.tar.gz"
sha256="2456b1599df239360e6d194ac72daf37955bd10baa47402aa4c73513d0c74bac"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
