pkgname=nirpkg
pkgver=0.1
pkgrel=73
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r73.tar.gz"
sha256="d06812504a2d546a360c8a097c9bc59c5bc3e7425e21e330295d1e01a8e1d1dc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
