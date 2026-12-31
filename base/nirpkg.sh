pkgname=nirpkg
pkgver=0.1
pkgrel=70
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r70.tar.gz"
sha256="625e2643974277d75b5cbf3d49a48a50b81f237de48aae8668d0a8e6aacb02a1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
