pkgname=nirpkg
pkgver=0.9
pkgrel=47
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r47.tar.gz"
sha256="9326a537210cfcaf6d57bc8e4fb06d93c5f34d5ac72ecf7d78a2e258b6d4007c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
