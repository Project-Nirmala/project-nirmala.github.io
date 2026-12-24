pkgname=nirpkg
pkgver=0.9
pkgrel=47
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r47.tar.gz"
sha256="448bc087eb25001f49bda6564620f65a66660553cffd3da76d285e19ceae4e8c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
