pkgname=nirpkg
pkgver=0.9
pkgrel=49
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r49.tar.gz"
sha256="05ec7856b1f25377660ca5bee9f13f302a4b4dfb15e78cbe1494bcf9df95b8f9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
