pkgname=nirpkg
pkgver=0.1
pkgrel=63
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r63.tar.gz"
sha256="bada6626294754e9fd06830e6ec846321b70fdc319c197520d13dec0b6ab4f03"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
