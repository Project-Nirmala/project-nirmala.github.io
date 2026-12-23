pkgname=nirpkg
pkgver=0.9
pkgrel=44
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r44.tar.gz"
sha256="16de53352d6f3fcd2b781217ef71148d1ade430b3abaac55bb9badaf3250e57d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
