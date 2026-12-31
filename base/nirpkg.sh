pkgname=nirpkg
pkgver=0.1
pkgrel=69
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r69.tar.gz"
sha256="a5cef67b5b4673e348facb6fc563b9efdd81c0a59cca188e40dd733204a0d1f2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
