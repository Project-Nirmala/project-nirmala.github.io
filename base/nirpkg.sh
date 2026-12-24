pkgname=nirpkg
pkgver=0.9
pkgrel=47
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r47.tar.gz"
sha256="ed54ffdeb793fef77250068d3f1c055af94bfac1434f2386b3effb9f4922b29b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
