pkgname=nirpkg
pkgver=0.9
pkgrel=44
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r44.tar.gz"
sha256="91ae9a16f7adbeae58127f64417c36c9a59ed6ee8774176ddabf3a3aebdc67be"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
