pkgname=nirpkg
pkgver=0.9
pkgrel=36
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r36.tar.gz"
sha256="206c2b6432f8061ff6092d8ad0074d7094ef458c8beb1c57ce10c635ceab9f8b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
