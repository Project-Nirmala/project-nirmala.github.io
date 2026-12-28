pkgname=nirpkg
pkgver=0.1
pkgrel=62
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r62.tar.gz"
sha256="1dc63a53d2c64c2fb507346e206c31e5ba12433c96d252b508429573121f9c4e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
