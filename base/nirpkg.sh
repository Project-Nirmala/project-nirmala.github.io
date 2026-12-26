pkgname=nirpkg
pkgver=0.9
pkgrel=51
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r51.tar.gz"
sha256="46d249b46cf5bfd88a14b5db3f3a2430aefb767c0476e917389a38a6de665d62"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
