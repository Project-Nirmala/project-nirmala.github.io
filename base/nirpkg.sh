pkgname=nirpkg
pkgver=0.9
pkgrel=49
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r49.tar.gz"
sha256="8bd1013eabdb6d8d89139663c102dcbc6f64aaa2d4f1f3a8eeac82877b53e9f2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
