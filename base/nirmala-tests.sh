pkgname=nirmala-tests
pkgver=0.9
pkgrel=47
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r47.tar.gz"
sha256="8a6b3d96174079ff4d6551f37db191f228967da9ed2af921c899603043bbdbcd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
