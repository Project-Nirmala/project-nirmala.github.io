pkgname=nirpkg
pkgver=0.9
pkgrel=51
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r51.tar.gz"
sha256="c56897a0e89cdf0258c7771979167c8f64b973e917537237a82a6e3261eec4a6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
