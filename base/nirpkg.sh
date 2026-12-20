pkgname=nirpkg
pkgver=0.9
pkgrel=36
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r36.tar.gz"
sha256="860925499ac509014c79ffe89d639505c658586df97f57c180422c043335ef82"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
