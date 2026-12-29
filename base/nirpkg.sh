pkgname=nirpkg
pkgver=0.1
pkgrel=63
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r63.tar.gz"
sha256="50595893be1955e67d48b241863e144e2016c1249cb4c115ea7733680fb84ec8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
