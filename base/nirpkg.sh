pkgname=nirpkg
pkgver=0.9
pkgrel=51
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r51.tar.gz"
sha256="cf801e8f92fdbde2d3846976522fb50d2a498d11556ae61868785a7a54139087"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
