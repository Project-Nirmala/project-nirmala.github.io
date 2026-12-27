pkgname=nirpkg
pkgver=0.9
pkgrel=52
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r52.tar.gz"
sha256="00e67bd26bcd891bb325ade499dd6bcf4a4aaeec756d74b7ee1e7c5726a46a6a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
