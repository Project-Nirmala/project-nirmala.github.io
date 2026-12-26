pkgname=nirpkg
pkgver=0.9
pkgrel=51
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r51.tar.gz"
sha256="40cbacbca65e9b81fb52ab35897c3e068643016d8c441b6e18ad3b4787f790e8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
