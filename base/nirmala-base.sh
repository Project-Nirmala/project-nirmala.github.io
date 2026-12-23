pkgname=nirmala-base
pkgver=0.9
pkgrel=43
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r43.tar.gz"
sha256="cef1884157bd822392bb95e03056271c57cb891baee01f92025d10753d1f55d8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
