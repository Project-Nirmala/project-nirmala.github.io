pkgname=nirpkg
pkgver=0.9
pkgrel=1
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r1.tar.gz"
sha256="fab5856256e7b8d497eb59700db27cd3d5aed58412627002523b3ede04b3a382"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
