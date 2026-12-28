pkgname=nirpkg
pkgver=0.1
pkgrel=62
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r62.tar.gz"
sha256="2059372dfc88dfa8fe242bf2f7bca0b611e3723432a0e3eb52e3a3e762b17ba1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
