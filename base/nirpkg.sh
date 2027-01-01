pkgname=nirpkg
pkgver=0.1
pkgrel=72
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r72.tar.gz"
sha256="93345029a0c6b4971a497ad3f6a14272860a5323d68923d77486bfb1b7f1bd90"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
