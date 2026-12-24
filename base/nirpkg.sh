pkgname=nirpkg
pkgver=0.9
pkgrel=1
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r1.tar.gz"
sha256="fda09b68cacccae86820f0bb6f8457f72a13e25afdb02f949c5669410a3b88ae"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
