pkgname=nirpkg
pkgver=0.9
pkgrel=33
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r33.tar.gz"
sha256="4bdd45674fc7b3fac8e112f22657b2a81a6d57a5adf18951c1f19f978bfdea45"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
