pkgname=nirpkg
pkgver=0.1
pkgrel=62
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r62.tar.gz"
sha256="ec9fa8908decf0054733d0fe3214df27c176cc81279a2585bb0aab758c7c7ac1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
