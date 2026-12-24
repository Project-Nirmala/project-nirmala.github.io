pkgname=nirpkg
pkgver=0.9
pkgrel=47
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r47.tar.gz"
sha256="7cf5aca6b66aea54de3e5617e304f78620cd22733d1bd43701f821743351bddd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
