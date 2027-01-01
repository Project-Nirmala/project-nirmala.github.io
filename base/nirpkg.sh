pkgname=nirpkg
pkgver=0.1
pkgrel=73
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r73.tar.gz"
sha256="5489fd981a4d5f773541c57f7254cb3fbb9365c3c4bed37a4746e4b597380446"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
