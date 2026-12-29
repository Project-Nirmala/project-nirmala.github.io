pkgname=nirpkg
pkgver=0.1
pkgrel=64
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r64.tar.gz"
sha256="63acbf8ab1bc7073f2475304c2bd1f96f89b08edac025d18667a44f606712fc4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
