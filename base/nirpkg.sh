pkgname=nirpkg
pkgver=0.9
pkgrel=43
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r43.tar.gz"
sha256="ace7ab9340224b553a0a6d27067d9389f38753120a9480bdc57c92cd45007a2a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
