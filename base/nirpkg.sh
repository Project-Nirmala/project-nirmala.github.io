pkgname=nirpkg
pkgver=0.9
pkgrel=33
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r33.tar.gz"
sha256="1c07e22ea6c72cf8a39efe6ddef91405a1244905335e611681c71506c3f979a5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
