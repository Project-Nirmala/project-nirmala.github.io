pkgname=nirpkg
pkgver=0.9
pkgrel=49
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r49.tar.gz"
sha256="08bbab6cd3dc8dc70f30de012de5ad8506639fe71b1295e323227105ed21b720"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
