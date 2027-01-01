pkgname=nirpkg
pkgver=0.1
pkgrel=72
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r72.tar.gz"
sha256="9454bc95b57393fa04b3497b59d940b7b038e66454823c88c757b8f901fba541"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
