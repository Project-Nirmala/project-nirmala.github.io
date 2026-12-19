pkgname=nirpkg
pkgver=0.9
pkgrel=34
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r34.tar.gz"
sha256="89243ac695ccb454876e35817e1d74303cb5225af7e0f2c6504d15373b61db40"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
