pkgname=nirpkg
pkgver=0.9
pkgrel=47
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r47.tar.gz"
sha256="2f6358d305cd7260a6d0a073c75722bad199ffa74dfbe07d754f276c19155a5d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
