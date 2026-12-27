pkgname=nirpkg
pkgver=0.9
pkgrel=56
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r56.tar.gz"
sha256="f03540ecf9215bbbb211efee2e856451584b81918fe9178999b4ca376326131d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
