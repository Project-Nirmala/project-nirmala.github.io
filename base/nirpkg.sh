pkgname=nirpkg
pkgver=0.1
pkgrel=72
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r72.tar.gz"
sha256="8a466ea1683ffc892528b81cf89233cea91c7bcaa30bae4dac52dc20e9d86bec"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
