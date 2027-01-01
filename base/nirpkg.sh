pkgname=nirpkg
pkgver=0.1
pkgrel=72
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r72.tar.gz"
sha256="4a6299a9fcfd3d5ec89a28dc6cfb262386c3823c9e24f6a800ca89c88478b0cc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
