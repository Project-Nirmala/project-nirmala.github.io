pkgname=nirpkg
pkgver=0.9
pkgrel=43
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r43.tar.gz"
sha256="e6cbd80d01322c8d2a1ec6041bca1a50e504330bec4105c8c0c4652d194b5b8c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
