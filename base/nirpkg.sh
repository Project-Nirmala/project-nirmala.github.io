pkgname=nirpkg
pkgver=0.9
pkgrel=44
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r44.tar.gz"
sha256="d1350a5171f42faef0639a20e277e1017a50811721b836c6c3d66167e6b30a83"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
