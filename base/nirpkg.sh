pkgname=nirpkg
pkgver=0.9
pkgrel=36
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r36.tar.gz"
sha256="2d3be9b7c6c905e02be1b2e65f335f620e11c52f66293695e9afa42823c6545a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
